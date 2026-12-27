import { and, desc, eq, gt, inArray, lt, sql } from "drizzle-orm";
import { db } from "../../db/index.js";
import {
   customerProfiles,
   notifications,
   vehicleStatusHistory,
   payments,
   rentalBookings,
   rentalListings,
   saleListings,
   salesOrderItems,
   salesOrders,
   vehicles,
} from "../../db/schema/index.js";
import { HttpError } from "../../utils/http-error.js";
import { generateNumber, processPayment } from "../../utils/payment.js";

const DAY_MS = 24 * 60 * 60 * 1000;
const money = (n: number) => n.toFixed(2);

// Orders point at customer_profiles, so make sure the user has one.
async function ensureCustomer(userId: string) {
   const [existing] = await db
      .select()
      .from(customerProfiles)
      .where(eq(customerProfiles.userId, userId));
   if (existing) return existing;
   const [created] = await db
      .insert(customerProfiles)
      .values({ userId })
      .returning();
   return created;
}

/* ---------------------------- RENT ---------------------------- */

export async function createRental(
   userId: string,
   input: {
      listingId: string;
      pickupAt: string;
      returnAt: string;
      pickupLocation: string;
      returnLocation?: string;
      driverName?: string;
      driverPhone?: string;
      customerNote?: string;
   },
) {
   const pickupAt = new Date(input.pickupAt);
   const returnAt = new Date(input.returnAt);
   if (isNaN(+pickupAt) || isNaN(+returnAt))
      throw new HttpError(400, "Invalid pickup or return date");
   if (returnAt <= pickupAt)
      throw new HttpError(400, "Return must be after pickup");
   if (!input.pickupLocation?.trim())
      throw new HttpError(400, "Pickup location is required");

   const customer = await ensureCustomer(userId);
   if (!customer) throw new HttpError(500, "Failed to create customer profile");

   return db.transaction(async (tx) => {
      const [listing] = await tx
         .select()
         .from(rentalListings)
         .where(
            and(
               eq(rentalListings.id, input.listingId),
               eq(rentalListings.status, "published"),
            ),
         );
      if (!listing) throw new HttpError(404, "Rental listing not available");

      const [vehicle] = await tx
         .select()
         .from(vehicles)
         .where(eq(vehicles.id, listing.vehicleId))
         .for("update");
      if (
         !vehicle ||
         !vehicle.isActive ||
         ["sold", "maintenance", "inactive"].includes(vehicle.operationalStatus)
      )
         throw new HttpError(409, "This vehicle is not available");

      const days = Math.max(1, Math.ceil((+returnAt - +pickupAt) / DAY_MS));
      if (days < listing.minimumRentalDays)
         throw new HttpError(400, `Minimum rental is ${listing.minimumRentalDays} day(s)`);
      if (listing.maximumRentalDays && days > listing.maximumRentalDays)
         throw new HttpError(400, `Maximum rental is ${listing.maximumRentalDays} day(s)`);
      if (listing.rentalType === "chauffeur" && !input.driverName?.trim())
         throw new HttpError(400, "Driver name is required for chauffeur rentals");

      // Prevent double booking: any active booking overlapping these dates.
      const overlap = await tx
         .select({ id: rentalBookings.id })
         .from(rentalBookings)
         .where(
            and(
               eq(rentalBookings.vehicleId, vehicle.id),
               inArray(rentalBookings.status, [
                  "pending",
                  "confirmed",
                  "awaiting_payment",
                  "paid",
                  "ready_for_pickup",
                  "active",
               ]),
               lt(rentalBookings.pickupAt, returnAt),
               gt(rentalBookings.returnAt, pickupAt),
            ),
         )
         .limit(1);
      if (overlap.length)
         throw new HttpError(409, "Vehicle is already booked for those dates");

      // Price is calculated on the server, never trusted from the frontend.
      const rentalAmount = Number(listing.dailyRate) * days;
      const deposit = Number(listing.securityDeposit);
      const total = rentalAmount + deposit;

      const [booking] = await tx
         .insert(rentalBookings)
         .values({
            bookingNumber: generateNumber("BKG"),
            customerId: customer.id,
            listingId: listing.id,
            vehicleId: vehicle.id,
            rentalType: listing.rentalType,
            status: "awaiting_payment",
            currency: listing.currency,
            pickupAt,
            returnAt,
            pickupLocation: input.pickupLocation,
            returnLocation: input.returnLocation || input.pickupLocation,
            dailyRate: listing.dailyRate,
            rentalDays: days,
            rentalAmount: money(rentalAmount),
            securityDeposit: listing.securityDeposit,
            totalAmount: money(total),
            driverName: input.driverName,
            driverPhone: input.driverPhone,
            customerNote: input.customerNote,
            createdBy: userId,
         })
         .returning();
      if (!booking) throw new HttpError(500, "Failed to create rental booking");
      await tx.insert(notifications).values({
         userId, channel: "in_app", subject: "Rental booking received",
         body: `Your rental booking ${booking.bookingNumber} has been received and is awaiting confirmation.`,
         metadata: { type: "rental_booking", bookingId: booking.id },
      });
      return booking;
   });
}

/* ----------------------------- BUY ---------------------------- */

export async function createSale(
   userId: string,
   input: { listingId: string; customerNote?: string },
) {
   const customer = await ensureCustomer(userId);
   if (!customer) throw new HttpError(404, "Customer profile not found");

   return db.transaction(async (tx) => {
      const [listing] = await tx
         .select()
         .from(saleListings)
         .where(
            and(
               eq(saleListings.id, input.listingId),
               eq(saleListings.status, "published"),
            ),
         );
      if (!listing) throw new HttpError(404, "Sale listing not available");

      // Atomic guard: only one buyer can flip available -> reserved.
      const [vehicle] = await tx
         .update(vehicles)
         .set({ operationalStatus: "reserved", updatedAt: new Date() })
         .where(
            and(
               eq(vehicles.id, listing.vehicleId),
               eq(vehicles.operationalStatus, "available"),
               eq(vehicles.isActive, true),
            ),
         )
         .returning();
      if (!vehicle) throw new HttpError(409, "This vehicle is no longer available");
      await tx.update(saleListings).set({ status: "reserved", updatedAt: new Date() }).where(eq(saleListings.id, listing.id));
      await tx.insert(vehicleStatusHistory).values({
         vehicleId: vehicle.id, previousStatus: "available", newStatus: "reserved",
         reason: "Reserved for a customer purchase order", changedBy: userId,
      });

      const [order] = await tx
         .insert(salesOrders)
         .values({
            orderNumber: generateNumber("ORD"),
            customerId: customer.id,
            status: "awaiting_payment",
            currency: listing.currency,
            subtotal: listing.askingPrice,
            totalAmount: listing.askingPrice,
            customerNote: input.customerNote,
            createdBy: userId,
         })
         .returning();
      if (!order) throw new HttpError(409, "Unable to create the purchase order");

      await tx.insert(salesOrderItems).values({
         orderId: order.id,
         listingId: listing.id,
         vehicleId: vehicle.id,
         vehicleTitle: listing.title,
         stockNumber: vehicle.stockNumber,
         quantity: 1,
         unitPrice: listing.askingPrice,
         lineTotal: listing.askingPrice,
      });
      await tx.insert(notifications).values({
         userId, channel: "in_app", subject: "Purchase order received",
         body: `Your purchase order ${order.orderNumber} has been received and is awaiting confirmation.`,
         metadata: { type: "sales_order", orderId: order.id },
      });
      return order;
   });
}

/* ----------------------------- PAY ---------------------------- */

export async function payRental(userId: string, bookingId: string) {
   const customer = await ensureCustomer(userId);
   if (!customer) throw new HttpError(500, "Failed to create customer profile");
   return db.transaction(async (tx) => {
      const [b] = await tx
         .select()
         .from(rentalBookings)
         .where(
            and(
               eq(rentalBookings.id, bookingId),
               eq(rentalBookings.customerId, customer.id),
            ),
         );
      if (!b) throw new HttpError(404, "Booking not found");
      if (b.status !== "awaiting_payment")
         throw new HttpError(409, "Booking is not awaiting payment");

      const [payment] = await tx
         .insert(payments)
         .values(
            processPayment({
               amount: b.totalAmount,
               currency: b.currency,
               target: { kind: "rental", rentalBookingId: b.id },
            }),
         )
         .returning();
      await tx
         .update(rentalBookings)
         .set({ status: "paid", confirmedAt: new Date(), updatedAt: new Date() })
         .where(eq(rentalBookings.id, b.id));
      return payment;
   });
}

export async function paySale(userId: string, orderId: string) {
   const customer = await ensureCustomer(userId);
   if (!customer) throw new HttpError(500, "Failed to create customer profile");
   return db.transaction(async (tx) => {
      const [o] = await tx
         .select()
         .from(salesOrders)
         .where(
            and(
               eq(salesOrders.id, orderId),
               eq(salesOrders.customerId, customer.id),
            ),
         );
      if (!o) throw new HttpError(404, "Order not found");
      if (o.status !== "awaiting_payment")
         throw new HttpError(409, "Order is not awaiting payment");

      const [payment] = await tx
         .insert(payments)
         .values(
            processPayment({
               amount: o.totalAmount,
               currency: o.currency,
               target: { kind: "sale", salesOrderId: o.id },
            }),
         )
         .returning();

      await tx
         .update(salesOrders)
         .set({ status: "paid", confirmedAt: new Date(), updatedAt: new Date() })
         .where(eq(salesOrders.id, o.id));

      const items = await tx
         .select()
         .from(salesOrderItems)
         .where(eq(salesOrderItems.orderId, o.id));
      for (const item of items) {
         await tx
            .update(vehicles)
            .set({ operationalStatus: "sold", updatedAt: new Date() })
            .where(eq(vehicles.id, item.vehicleId));
         if (item.listingId)
            await tx
               .update(saleListings)
               .set({ status: "completed", updatedAt: new Date() })
               .where(eq(saleListings.id, item.listingId));
      }
      return payment;
   });
}

/* ------------------------- MY ORDERS -------------------------- */

export async function getMyOrders(userId: string) {
   const customer = await ensureCustomer(userId);
   if (!customer) throw new HttpError(500, "Failed to create customer profile");
   const [rentals, sales] = await Promise.all([
      db
         .select()
         .from(rentalBookings)
         .where(eq(rentalBookings.customerId, customer.id))
         .orderBy(desc(rentalBookings.createdAt)),
      db
         .select({
            order: salesOrders,
            vehicleTitle: salesOrderItems.vehicleTitle,
         })
         .from(salesOrders)
         .innerJoin(salesOrderItems, eq(salesOrderItems.orderId, salesOrders.id))
         .where(eq(salesOrders.customerId, customer.id))
         .orderBy(desc(salesOrders.createdAt)),
   ]);
   return { rentals, sales };
}

