// import { and, desc, eq, sql } from "drizzle-orm";
// import { db } from "../../db/index.js";
// import {
//    customerProfiles,
//    payments,
//    rentalBookings,
//    rentalBookingStatusEnum,
//    saleListings,
//    salesOrderItems,
//    salesOrders,
//    salesOrderStatusEnum,
//    users,
//    vehicleMakes,
//    vehicleModels,
//    vehicles,
// } from "../../db/schema/index.js";
// import { HttpError } from "../../utils/http-error.js";

// export type SaleType = "buy" | "rent";

// export type SaleRow = {
//    id: string;
//    type: SaleType;
//    number: string;
//    customerName: string;
//    customerEmail: string;
//    vehicle: string;
//    amount: string;
//    currency: string;
//    status: string;
//    pickupAt?: Date | null;
//    returnAt?: Date | null;
//    createdAt: Date;
// };

// /* ------------------------------ LIST ------------------------------ */

// export async function getSales(q: {
//    type?: string;
//    status?: string;
//    search?: string;
//    page?: number;
//    limit?: number;
// }) {
//    const page = Math.max(1, q.page ?? 1);
//    const limit = Math.min(100, Math.max(1, q.limit ?? 20));

//    let rows: SaleRow[] = [];

//    if (q.type !== "rent") {
//       const sales = await db
//          .select({
//             id: salesOrders.id,
//             number: salesOrders.orderNumber,
//             name: users.name,
//             email: users.email,
//             vehicle: salesOrderItems.vehicleTitle,
//             amount: salesOrders.totalAmount,
//             currency: salesOrders.currency,
//             status: salesOrders.status,
//             createdAt: salesOrders.createdAt,
//          })
//          .from(salesOrders)
//          .innerJoin(customerProfiles, eq(customerProfiles.id, salesOrders.customerId))
//          .innerJoin(users, eq(users.id, customerProfiles.userId))
//          .innerJoin(salesOrderItems, eq(salesOrderItems.orderId, salesOrders.id))
//          .orderBy(desc(salesOrders.createdAt));
//       rows.push(
//          ...sales.map((s) => ({
//             id: s.id,
//             type: "buy" as const,
//             number: s.number,
//             customerName: s.name,
//             customerEmail: s.email,
//             vehicle: s.vehicle,
//             amount: s.amount,
//             currency: s.currency,
//             status: s.status,
//             createdAt: s.createdAt,
//          })),
//       );
//    }

//    if (q.type !== "buy") {
//       const rentals = await db
//          .select({
//             id: rentalBookings.id,
//             number: rentalBookings.bookingNumber,
//             name: users.name,
//             email: users.email,
//             make: vehicleMakes.name,
//             model: vehicleModels.name,
//             year: vehicles.year,
//             amount: rentalBookings.totalAmount,
//             currency: rentalBookings.currency,
//             status: rentalBookings.status,
//             pickupAt: rentalBookings.pickupAt,
//             returnAt: rentalBookings.returnAt,
//             createdAt: rentalBookings.createdAt,
//          })
//          .from(rentalBookings)
//          .innerJoin(customerProfiles, eq(customerProfiles.id, rentalBookings.customerId))
//          .innerJoin(users, eq(users.id, customerProfiles.userId))
//          .innerJoin(vehicles, eq(vehicles.id, rentalBookings.vehicleId))
//          .innerJoin(vehicleMakes, eq(vehicleMakes.id, vehicles.makeId))
//          .innerJoin(vehicleModels, eq(vehicleModels.id, vehicles.modelId))
//          .orderBy(desc(rentalBookings.createdAt));
//       rows.push(
//          ...rentals.map((r) => ({
//             id: r.id,
//             type: "rent" as const,
//             number: r.number,
//             customerName: r.name,
//             customerEmail: r.email,
//             vehicle: `${r.make} ${r.model} ${r.year}`,
//             amount: r.amount,
//             currency: r.currency,
//             status: r.status,
//             pickupAt: r.pickupAt,
//             returnAt: r.returnAt,
//             createdAt: r.createdAt,
//          })),
//       );
//    }

//    if (q.status) rows = rows.filter((r) => r.status === q.status);
//    if (q.search) {
//       const s = q.search.toLowerCase();
//       rows = rows.filter((r) =>
//          [r.number, r.customerName, r.customerEmail, r.vehicle].some((v) =>
//             v.toLowerCase().includes(s),
//          ),
//       );
//    }

//    rows.sort((a, b) => +b.createdAt - +a.createdAt);
//    const total = rows.length;
//    return {
//       items: rows.slice((page - 1) * limit, page * limit),
//       total,
//       page,
//       limit,
//    };
// }

// /* ----------------------------- SUMMARY ---------------------------- */

// export async function getSummary() {
//    const [[revenue], [rentals], [sales], [pendingRentals], [pendingSales]] =
//       await Promise.all([
//          db
//             .select({ v: sql<string>`coalesce(sum(${payments.amount}), 0)` })
//             .from(payments)
//             .where(eq(payments.status, "successful")),
//          db.select({ v: sql<number>`count(*)::int` }).from(rentalBookings),
//          db.select({ v: sql<number>`count(*)::int` }).from(salesOrders),
//          db
//             .select({ v: sql<number>`count(*)::int` })
//             .from(rentalBookings)
//             .where(sql`${rentalBookings.status} in ('pending','awaiting_payment')`),
//          db
//             .select({ v: sql<number>`count(*)::int` })
//             .from(salesOrders)
//             .where(sql`${salesOrders.status} in ('pending','awaiting_payment')`),
//       ]);
//    return {
//       totalRevenue: revenue.v,
//       rentalsCount: rentals.v,
//       salesCount: sales.v,
//       pendingCount: pendingRentals.v + pendingSales.v,
//    };
// }

// /* ------------------------------ DETAIL ---------------------------- */

// export async function getSaleDetail(type: SaleType, id: string) {
//    if (type === "rent") {
//       const [booking] = await db
//          .select()
//          .from(rentalBookings)
//          .where(eq(rentalBookings.id, id));
//       if (!booking) throw new HttpError(404, "Booking not found");
//       const [customer] = await db
//          .select({ name: users.name, email: users.email, phone: users.phone })
//          .from(customerProfiles)
//          .innerJoin(users, eq(users.id, customerProfiles.userId))
//          .where(eq(customerProfiles.id, booking.customerId));
//       const pays = await db
//          .select()
//          .from(payments)
//          .where(eq(payments.rentalBookingId, id));
//       return { type, order: booking, customer, payments: pays };
//    }

//    const [order] = await db.select().from(salesOrders).where(eq(salesOrders.id, id));
//    if (!order) throw new HttpError(404, "Order not found");
//    const [customer] = await db
//       .select({ name: users.name, email: users.email, phone: users.phone })
//       .from(customerProfiles)
//       .innerJoin(users, eq(users.id, customerProfiles.userId))
//       .where(eq(customerProfiles.id, order.customerId));
//    const items = await db
//       .select()
//       .from(salesOrderItems)
//       .where(eq(salesOrderItems.orderId, id));
//    const pays = await db.select().from(payments).where(eq(payments.salesOrderId, id));
//    return { type, order, items, customer, payments: pays };
// }

// /* ------------------------- UPDATE STATUS -------------------------- */

// export async function updateStatus(type: SaleType, id: string, status: string) {
//    const now = new Date();

//    if (type === "rent") {
//       if (!(rentalBookingStatusEnum.enumValues as readonly string[]).includes(status))
//          throw new HttpError(400, "Invalid status");
//       const [row] = await db
//          .update(rentalBookings)
//          .set({
//             status: status as any,
//             updatedAt: now,
//             ...(status === "confirmed" && { confirmedAt: now }),
//             ...(status === "completed" && { completedAt: now, actualReturnAt: now }),
//             ...(status === "active" && { actualPickupAt: now }),
//             ...(status === "cancelled" && { cancelledAt: now }),
//          })
//          .where(eq(rentalBookings.id, id))
//          .returning();
//       if (!row) throw new HttpError(404, "Booking not found");
//       return row;
//    }

//    if (!(salesOrderStatusEnum.enumValues as readonly string[]).includes(status))
//       throw new HttpError(400, "Invalid status");

//    return db.transaction(async (tx) => {
//       const [current] = await tx.select().from(salesOrders).where(eq(salesOrders.id, id));
//       if (!current) throw new HttpError(404, "Order not found");

//       const [row] = await tx
//          .update(salesOrders)
//          .set({
//             status: status as any,
//             updatedAt: now,
//             ...(status === "confirmed" && { confirmedAt: now }),
//             ...(status === "completed" && { completedAt: now }),
//             ...(status === "cancelled" && { cancelledAt: now }),
//          })
//          .where(eq(salesOrders.id, id))
//          .returning();

//       // Cancelling an unpaid order puts the car back on the market.
//       const wasPaid = ["paid", "processing", "completed"].includes(current.status);
//       if (status === "cancelled" && !wasPaid) {
//          const items = await tx
//             .select()
//             .from(salesOrderItems)
//             .where(eq(salesOrderItems.orderId, id));
//          for (const item of items)
//             await tx
//                .update(vehicles)
//                .set({ operationalStatus: "available", updatedAt: now })
//                .where(
//                   and(eq(vehicles.id, item.vehicleId), eq(vehicles.operationalStatus, "reserved")),
//                );
//       }
//       return row;
//    });
// }

import { and, desc, eq, sql } from "drizzle-orm";
import { db } from "../../db/index.js";
import {
   customerProfiles,
   notifications,
   vehicleStatusHistory,
   rentalBookings,
   rentalBookingStatusEnum,
   saleListings,
   salesOrderItems,
   salesOrders,
   salesOrderStatusEnum,
   users,
   vehicleMakes,
   vehicleModels,
   vehicles,
} from "../../db/schema/index.js";
import { HttpError } from "../../utils/http-error.js";

export type SaleType = "buy" | "rent";

export type SaleRow = {
   id: string;
   type: SaleType;
   number: string;
   customerName: string;
   customerEmail: string;
   vehicle: string;
   amount: string;
   currency: string;
   status: string;
   pickupAt?: Date | null;
   returnAt?: Date | null;
   createdAt: Date;
};

/* ------------------------------ LIST ------------------------------ */

export async function getSales(q: {
   type?: string;
   status?: string;
   search?: string;
   page?: number;
   limit?: number;
}) {
   const page = Math.max(1, q.page ?? 1);
   const limit = Math.min(100, Math.max(1, q.limit ?? 20));

   let rows: SaleRow[] = [];

   if (q.type !== "rent") {
      const sales = await db
         .select({
            id: salesOrders.id,
            number: salesOrders.orderNumber,
            name: users.name,
            email: users.email,
            vehicle: salesOrderItems.vehicleTitle,
            amount: salesOrders.totalAmount,
            currency: salesOrders.currency,
            status: salesOrders.status,
            createdAt: salesOrders.createdAt,
         })
         .from(salesOrders)
         .innerJoin(customerProfiles, eq(customerProfiles.id, salesOrders.customerId))
         .innerJoin(users, eq(users.id, customerProfiles.userId))
         .innerJoin(salesOrderItems, eq(salesOrderItems.orderId, salesOrders.id))
         .orderBy(desc(salesOrders.createdAt));
      rows.push(
         ...sales.map((s) => ({
            id: s.id,
            type: "buy" as const,
            number: s.number,
            customerName: s.name,
            customerEmail: s.email,
            vehicle: s.vehicle,
            amount: s.amount,
            currency: s.currency,
            status: s.status,
            createdAt: s.createdAt,
         })),
      );
   }

   if (q.type !== "buy") {
      const rentals = await db
         .select({
            id: rentalBookings.id,
            number: rentalBookings.bookingNumber,
            name: users.name,
            email: users.email,
            make: vehicleMakes.name,
            model: vehicleModels.name,
            year: vehicles.year,
            amount: rentalBookings.totalAmount,
            currency: rentalBookings.currency,
            status: rentalBookings.status,
            pickupAt: rentalBookings.pickupAt,
            returnAt: rentalBookings.returnAt,
            createdAt: rentalBookings.createdAt,
         })
         .from(rentalBookings)
         .innerJoin(customerProfiles, eq(customerProfiles.id, rentalBookings.customerId))
         .innerJoin(users, eq(users.id, customerProfiles.userId))
         .innerJoin(vehicles, eq(vehicles.id, rentalBookings.vehicleId))
         .innerJoin(vehicleMakes, eq(vehicleMakes.id, vehicles.makeId))
         .innerJoin(vehicleModels, eq(vehicleModels.id, vehicles.modelId))
         .orderBy(desc(rentalBookings.createdAt));
      rows.push(
         ...rentals.map((r) => ({
            id: r.id,
            type: "rent" as const,
            number: r.number,
            customerName: r.name,
            customerEmail: r.email,
            vehicle: `${r.make} ${r.model} ${r.year}`,
            amount: r.amount,
            currency: r.currency,
            status: r.status,
            pickupAt: r.pickupAt,
            returnAt: r.returnAt,
            createdAt: r.createdAt,
         })),
      );
   }

   if (q.status) rows = rows.filter((r) => r.status === q.status);
   if (q.search) {
      const s = q.search.toLowerCase();
      rows = rows.filter((r) =>
         [r.number, r.customerName, r.customerEmail, r.vehicle].some((v) =>
            v.toLowerCase().includes(s),
         ),
      );
   }

   rows.sort((a, b) => +b.createdAt - +a.createdAt);
   const total = rows.length;
   return {
      items: rows.slice((page - 1) * limit, page * limit),
      total,
      page,
      limit,
   };
}

/* ----------------------------- SUMMARY ---------------------------- */

export async function getSummary() {
   const [[sales], [rentals], [pendingRentals], [pendingSales], [completedSales], [completedRentals], [cancelledSales], 
   
   [cancelledRentals], [salesValue], [rentalValue]] = await Promise.all([
      db.select({ v: sql<number>`count(*)::int` }).from(salesOrders),
      db.select({ v: sql<number>`count(*)::int` }).from(rentalBookings),
      db.select({ v: sql<number>`count(*)::int` }).from(rentalBookings).where(sql`${rentalBookings.status} in ('pending','awaiting_payment')`),
      db.select({ v: sql<number>`count(*)::int` }).from(salesOrders).where(sql`${salesOrders.status} in ('pending','awaiting_payment')`),
      db.select({ v: sql<number>`count(*)::int` }).from(salesOrders).where(eq(salesOrders.status, "completed")),
      db.select({ v: sql<number>`count(*)::int` }).from(rentalBookings).where(eq(rentalBookings.status, "completed")),
      db.select({ v: sql<number>`count(*)::int` }).from(salesOrders).where(eq(salesOrders.status, "cancelled")),
      db.select({ v: sql<number>`count(*)::int` }).from(rentalBookings).where(eq(rentalBookings.status, "cancelled")),
      db.select({ v: sql<string>`coalesce(sum(${salesOrders.totalAmount}), 0)` }).from(salesOrders).where(sql`${salesOrders.status} not in ('cancelled')`),
      db.select({ v: sql<string>`coalesce(sum(${rentalBookings.totalAmount}), 0)` }).from(rentalBookings).where(sql`${rentalBookings.status} not in ('cancelled')`),
   ]);
   return {
      salesCount: sales?.v ?? 0, rentalsCount: rentals?.v ?? 0,
      pendingCount: (pendingSales?.v ?? 0) + (pendingRentals?.v ?? 0),
      completedCount: (completedSales?.v ?? 0) + (completedRentals?.v ?? 0),
      cancelledCount: (cancelledSales?.v ?? 0) + (cancelledRentals?.v ?? 0),
      orderValue: (Number(salesValue?.v ?? 0) + Number(rentalValue?.v ?? 0)).toFixed(2),
      salesOrderValue: salesValue?.v ?? "0", rentalBookingValue: rentalValue?.v ?? "0",
      revenueNote: "Order value only; payment collection is not tracked in this dashboard.",
   };
}

/* ------------------------------ DETAIL ---------------------------- */

export async function getSaleDetail(type: SaleType, id: string) {
   if (type === "rent") {
      const [booking] = await db
         .select()
         .from(rentalBookings)
         .where(eq(rentalBookings.id, id));
      if (!booking) throw new HttpError(404, "Booking not found");
      const [customer] = await db
         .select({ name: users.name, email: users.email, phone: users.phone })
         .from(customerProfiles)
         .innerJoin(users, eq(users.id, customerProfiles.userId))
         .where(eq(customerProfiles.id, booking.customerId));
      return { type, order: booking, customer };
   }

   const [order] = await db.select().from(salesOrders).where(eq(salesOrders.id, id));
   if (!order) throw new HttpError(404, "Order not found");
   const [customer] = await db
      .select({ name: users.name, email: users.email, phone: users.phone })
      .from(customerProfiles)
      .innerJoin(users, eq(users.id, customerProfiles.userId))
      .where(eq(customerProfiles.id, order.customerId));
   const items = await db
      .select()
      .from(salesOrderItems)
      .where(eq(salesOrderItems.orderId, id));
   return { type, order, items, customer };
}

/* ------------------------- UPDATE STATUS -------------------------- */

export async function updateStatus(type: SaleType, id: string, status: string, actorUserId?: string) {
   const now = new Date();
   if (type === "rent") {
      if (!(rentalBookingStatusEnum.enumValues as readonly string[]).includes(status)) throw new HttpError(400, "Invalid status");
      return db.transaction(async (tx) => {
         const [current] = await tx.select().from(rentalBookings).where(eq(rentalBookings.id, id));
         if (!current) throw new HttpError(404, "Booking not found");
         const [row] = await tx.update(rentalBookings).set({
            status: status as any, updatedAt: now,
            ...(status === "confirmed" && { confirmedAt: now }),
            ...(status === "completed" && { completedAt: now, actualReturnAt: now }),
            ...(status === "active" && { actualPickupAt: now }),
            ...(status === "cancelled" && { cancelledAt: now }),
         }).where(eq(rentalBookings.id, id)).returning();
         const [profile] = await tx.select().from(customerProfiles).where(eq(customerProfiles.id, current.customerId));
         if (profile) await tx.insert(notifications).values({
            userId: profile.userId, channel: "in_app", subject: "Rental booking updated",
            body: `Your rental booking ${current.bookingNumber} is now ${status.replaceAll("_", " ")}.`,
            metadata: { type: "rental_booking", bookingId: id, status },
         });
         return row;
      });
   }

   if (!(salesOrderStatusEnum.enumValues as readonly string[]).includes(status)) throw new HttpError(400, "Invalid status");
   return db.transaction(async (tx) => {
      const [current] = await tx.select().from(salesOrders).where(eq(salesOrders.id, id));
      if (!current) throw new HttpError(404, "Order not found");
      const [row] = await tx.update(salesOrders).set({
         status: status as any, updatedAt: now,
         ...(status === "confirmed" && { confirmedAt: now }),
         ...(status === "completed" && { completedAt: now }),
         ...(status === "cancelled" && { cancelledAt: now }),
      }).where(eq(salesOrders.id, id)).returning();
      const items = await tx.select().from(salesOrderItems).where(eq(salesOrderItems.orderId, id));
      if (status === "completed") {
         for (const item of items) {
            if (item.listingId) await tx.update(saleListings).set({ status: "completed", updatedAt: now }).where(eq(saleListings.id, item.listingId));
            const [changed] = await tx.update(vehicles).set({ operationalStatus: "sold", updatedAt: now })
               .where(and(eq(vehicles.id, item.vehicleId), eq(vehicles.operationalStatus, "reserved"))).returning({ id: vehicles.id });
            if (changed) await tx.insert(vehicleStatusHistory).values({ vehicleId: changed.id, previousStatus: "reserved", newStatus: "sold", reason: `Purchase order ${current.orderNumber} completed`, changedBy: actorUserId ?? null });
         }
      }
      const wasPaid = ["paid", "processing", "completed"].includes(current.status);
      if (status === "cancelled" && !wasPaid) {
         for (const item of items) {
            if (item.listingId) await tx.update(saleListings).set({ status: "published", updatedAt: now }).where(eq(saleListings.id, item.listingId));
            const [released] = await tx.update(vehicles).set({ operationalStatus: "available", updatedAt: now })
               .where(and(eq(vehicles.id, item.vehicleId), eq(vehicles.operationalStatus, "reserved"))).returning({ id: vehicles.id });
            if (released) await tx.insert(vehicleStatusHistory).values({ vehicleId: released.id, previousStatus: "reserved", newStatus: "available", reason: `Purchase order ${current.orderNumber} cancelled`, changedBy: actorUserId ?? null });
         }
      }
      const [profile] = await tx.select().from(customerProfiles).where(eq(customerProfiles.id, current.customerId));
      if (profile) await tx.insert(notifications).values({
         userId: profile.userId, channel: "in_app", subject: "Purchase order updated",
         body: `Your purchase order ${current.orderNumber} is now ${status.replaceAll("_", " ")}.`,
         metadata: { type: "sales_order", orderId: id, status },
      });
      return row;
   });
}
