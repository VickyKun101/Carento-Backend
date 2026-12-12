import { Router } from "express";
import { and, desc, eq } from "drizzle-orm";
import { authenticate, type AuthRequest } from "../../middleware/auth.middleware.js";
import { requireAdmin } from "../../middleware/admin.middleware.js";
import { db } from "../../db/index.js";
import { customerAddresses, customerProfiles, maintenanceRecords, salesDeliveries, salesOrders, rentalBookings, rentalAgreements, rentalInspections } from "../../db/schema/index.js";

const router:Router = Router();
router.use(authenticate);

async function customerIdFor(userId: string) {
  let [profile] = await db.select().from(customerProfiles).where(eq(customerProfiles.userId, userId)).limit(1);
  if (!profile) {
    const [created] = await db.insert(customerProfiles).values({ userId }).returning();
    if (!created) throw new Error("Unable to create customer profile");
    profile = created;
  }
  return profile.id;
}

// Customer-owned address book. Every query is scoped through the authenticated profile.
router.get("/addresses", async (req, res) => {
  try { const customerId = await customerIdFor((req as AuthRequest).user!.id); const items = await db.select().from(customerAddresses).where(eq(customerAddresses.customerId, customerId)).orderBy(desc(customerAddresses.isDefault), desc(customerAddresses.createdAt)); res.json({ status: true, data: items }); }
  catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to load addresses" }); }
});
router.post("/addresses", async (req, res) => {
  try {
    const customerId = await customerIdFor((req as AuthRequest).user!.id);
    const { recipientName, phone, addressLine1, addressLine2, city, state, countryCode, postalCode, label, isDefault } = req.body ?? {};
    if (![recipientName, addressLine1, city, state].every((v) => typeof v === "string" && v.trim())) return res.status(400).json({ status: false, message: "Recipient name, address, city and state are required" });
    const item = await db.transaction(async (tx) => {
      if (isDefault) await tx.update(customerAddresses).set({ isDefault: false }).where(eq(customerAddresses.customerId, customerId));
      const [created] = await tx.insert(customerAddresses).values({ customerId, recipientName: recipientName.trim(), phone: phone || null, addressLine1: addressLine1.trim(), addressLine2: addressLine2 || null, city: city.trim(), state: state.trim(), countryCode: countryCode || "NG", postalCode: postalCode || null, label: label || "Home", isDefault: Boolean(isDefault) }).returning();
      return created;
    });
    res.status(201).json({ status: true, data: item });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to save address" }); }
});
router.patch("/addresses/:id", async (req, res) => {
  try {
    const customerId = await customerIdFor((req as AuthRequest).user!.id);
    const allowed = ["recipientName", "phone", "addressLine1", "addressLine2", "city", "state", "countryCode", "postalCode", "label", "isDefault"];
    const patch: Record<string, unknown> = {};
    for (const key of allowed) if (req.body?.[key] !== undefined) patch[key] = req.body[key];
    if (Object.keys(patch).length === 0) return res.status(400).json({ status: false, message: "No address changes supplied" });
    const item = await db.transaction(async (tx) => {
      if (patch.isDefault === true) await tx.update(customerAddresses).set({ isDefault: false }).where(eq(customerAddresses.customerId, customerId));
      const [updated] = await tx.update(customerAddresses).set(patch as any).where(and(eq(customerAddresses.id, String(req.params.id)), eq(customerAddresses.customerId, customerId))).returning();
      return updated;
    });
    if (!item) return res.status(404).json({ status: false, message: "Address not found" });
    res.json({ status: true, data: item });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to update address" }); }
});
router.delete("/addresses/:id", async (req, res) => {
  try { const customerId = await customerIdFor((req as AuthRequest).user!.id); const [removed] = await db.delete(customerAddresses).where(and(eq(customerAddresses.id, String(req.params.id)), eq(customerAddresses.customerId, customerId))).returning({ id: customerAddresses.id }); if (!removed) return res.status(404).json({ status: false, message: "Address not found" }); res.json({ status: true, message: "Address deleted" }); }
  catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to delete address" }); }
});

// Fleet maintenance register: administrative access only.
router.get("/maintenance", requireAdmin, async (_req, res) => {
  try { const items = await db.select().from(maintenanceRecords).orderBy(desc(maintenanceRecords.createdAt)).limit(200); res.json({ status: true, data: items }); }
  catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to load maintenance records" }); }
});
router.post("/maintenance", requireAdmin, async (req, res) => {
  try {
    const { vehicleId, title, description, serviceProvider, scheduledAt, cost, currency, odometerKm } = req.body ?? {};
    if (!vehicleId || !String(title ?? "").trim()) return res.status(400).json({ status: false, message: "Vehicle and maintenance title are required" });
    const actor = (req as AuthRequest).user!;
    const [item] = await db.insert(maintenanceRecords).values({ vehicleId, title: String(title).trim(), description: description || null, serviceProvider: serviceProvider || null, scheduledAt: scheduledAt ? new Date(scheduledAt) : null, cost: String(cost ?? 0), currency: currency || "NGN", odometerKm: odometerKm == null ? null : Number(odometerKm), createdBy: actor.id }).returning();
    res.status(201).json({ status: true, data: item });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to create maintenance record" }); }
});
router.patch("/maintenance/:id", requireAdmin, async (req, res) => {
  try {
    const allowed = ["title", "description", "serviceProvider", "status", "scheduledAt", "startedAt", "completedAt", "odometerKm", "cost", "invoiceStorageKey"];
    const patch: Record<string, unknown> = { updatedAt: new Date() };
    for (const key of allowed) if (req.body?.[key] !== undefined) patch[key] = req.body[key];
    for (const key of ["scheduledAt", "startedAt", "completedAt"] as const) if (typeof patch[key] === "string") patch[key] = new Date(patch[key] as string);
    const [item] = await db.update(maintenanceRecords).set(patch as any).where(eq(maintenanceRecords.id, String(req.params.id))).returning();
    if (!item) return res.status(404).json({ status: false, message: "Maintenance record not found" });
    res.json({ status: true, data: item });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to update maintenance record" }); }
});

// Purchase delivery records. This tracks fulfilment, not payment collection.
router.get("/sales-deliveries", requireAdmin, async (_req, res) => {
  try { const items = await db.select().from(salesDeliveries).orderBy(desc(salesDeliveries.createdAt)).limit(200); res.json({ status: true, data: items }); }
  catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to load deliveries" }); }
});
router.post("/sales-deliveries", requireAdmin, async (req, res) => {
  try {
    const { orderId, recipientName, recipientPhone, addressLine1, addressLine2, city, state, countryCode, trackingReference } = req.body ?? {};
    if (!orderId || !recipientName || !addressLine1 || !city || !state) return res.status(400).json({ status: false, message: "Order, recipient and delivery address are required" });
    const [order] = await db.select({ id: salesOrders.id }).from(salesOrders).where(eq(salesOrders.id, orderId));
    if (!order) return res.status(404).json({ status: false, message: "Purchase order not found" });
    const [item] = await db.insert(salesDeliveries).values({ orderId, recipientName, recipientPhone: recipientPhone || null, addressLine1, addressLine2: addressLine2 || null, city, state, countryCode: countryCode || "NG", trackingReference: trackingReference || null }).returning();
    res.status(201).json({ status: true, data: item });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to create delivery record" }); }
});
router.patch("/sales-deliveries/:id", requireAdmin, async (req, res) => {
  try {
    const patch: Record<string, unknown> = {};
    for (const key of ["trackingReference", "recipientName", "recipientPhone", "addressLine1", "addressLine2", "city", "state"] as const) if (req.body?.[key] !== undefined) patch[key] = req.body[key];
    if (req.body?.delivered === true) patch.deliveredAt = new Date();
    if (req.body?.delivered === false) patch.deliveredAt = null;
    const [item] = await db.update(salesDeliveries).set(patch as any).where(eq(salesDeliveries.id, String(req.params.id))).returning();
    if (!item) return res.status(404).json({ status: false, message: "Delivery record not found" });
    res.json({ status: true, data: item });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to update delivery" }); }
});

// Rental agreements are versioned by termsVersion; customer acceptance is recorded separately.
router.get("/rentals/:bookingId/agreement", requireAdmin, async (req, res) => {
  try { const [item] = await db.select().from(rentalAgreements).where(eq(rentalAgreements.bookingId, String(req.params.bookingId))); res.json({ status: true, data: item ?? null }); }
  catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to load rental agreement" }); }
});
router.post("/rentals/:bookingId/agreement", requireAdmin, async (req, res) => {
  try {
    const bookingId = String(req.params.bookingId);
    const [booking] = await db.select({ id: rentalBookings.id }).from(rentalBookings).where(eq(rentalBookings.id, bookingId));
    if (!booking) return res.status(404).json({ status: false, message: "Rental booking not found" });
    const [existing] = await db.select().from(rentalAgreements).where(eq(rentalAgreements.bookingId, bookingId));
    if (existing) return res.status(409).json({ status: false, message: "An agreement already exists for this booking" });
    const actor = (req as AuthRequest).user!;
    const [item] = await db.insert(rentalAgreements).values({ bookingId, agreementNumber: `AGR-${Date.now()}-${Math.floor(Math.random()*9000+1000)}`, termsVersion: String(req.body?.termsVersion || "v1"), staffUserId: actor.id }).returning();
    res.status(201).json({ status: true, data: item });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to create rental agreement" }); }
});
router.post("/rentals/:bookingId/agreement/accept", async (req, res) => {
  try {
    const userId = (req as AuthRequest).user!.id;
    const [profile] = await db.select().from(customerProfiles).where(eq(customerProfiles.userId, userId));
    if (!profile) return res.status(404).json({ status: false, message: "Customer profile not found" });
    const bookingId = String(req.params.bookingId);
    const [booking] = await db.select().from(rentalBookings).where(and(eq(rentalBookings.id, bookingId), eq(rentalBookings.customerId, profile.id)));
    if (!booking) return res.status(404).json({ status: false, message: "Rental booking not found" });
    const [agreement] = await db.update(rentalAgreements).set({ customerAcceptedAt: new Date() }).where(eq(rentalAgreements.bookingId, bookingId)).returning();
    if (!agreement) return res.status(404).json({ status: false, message: "Rental agreement has not been prepared" });
    res.json({ status: true, data: agreement });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to accept rental agreement" }); }
});

// Pickup and return inspection records. Image upload is deliberately deferred until private storage is selected.
router.get("/rentals/:bookingId/inspections", requireAdmin, async (req, res) => {
  try { const items = await db.select().from(rentalInspections).where(eq(rentalInspections.bookingId, String(req.params.bookingId))).orderBy(desc(rentalInspections.createdAt)); res.json({ status: true, data: items }); }
  catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to load inspections" }); }
});
router.post("/rentals/:bookingId/inspections", requireAdmin, async (req, res) => {
  try {
    const bookingId = String(req.params.bookingId);
    const [booking] = await db.select().from(rentalBookings).where(eq(rentalBookings.id, bookingId));
    if (!booking) return res.status(404).json({ status: false, message: "Rental booking not found" });
    const { inspectionType, status, odometerKm, fuelLevelPercent, notes } = req.body ?? {};
    if (!["pickup", "return", "maintenance", "sale"].includes(inspectionType)) return res.status(400).json({ status: false, message: "Invalid inspection type" });
    const actor = (req as AuthRequest).user!;
    const [item] = await db.insert(rentalInspections).values({ bookingId, vehicleId: booking.vehicleId, inspectionType, status: status || "pending", odometerKm: odometerKm == null ? null : Number(odometerKm), fuelLevelPercent: fuelLevelPercent == null ? null : Number(fuelLevelPercent), notes: notes || null, inspectedBy: actor.id, inspectedAt: new Date() }).returning();
    res.status(201).json({ status: true, data: item });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to create inspection" }); }
});

export default router;
