import { Router } from "express";
import { desc, eq, ilike, and, gte, lte } from "drizzle-orm";
import { authenticate } from "../../middleware/auth.middleware.js";
import { requireAdmin } from "../../middleware/admin.middleware.js";
import { db } from "../../db/index.js";
import { auditLogs, users } from "../../db/schema/index.js";

const router:Router = Router();
router.use(authenticate, requireAdmin);
router.get("/", async (req, res) => {
  try {
    const page = Math.max(1, Number(req.query.page) || 1);
    const limit = Math.min(100, Math.max(1, Number(req.query.limit) || 30));
    const filters = [];
    if (req.query.action) filters.push(ilike(auditLogs.action, `%${String(req.query.action)}%`));
    if (req.query.entityType) filters.push(eq(auditLogs.entityType, String(req.query.entityType)));
    if (req.query.from) filters.push(gte(auditLogs.createdAt, new Date(String(req.query.from))));
    if (req.query.to) filters.push(lte(auditLogs.createdAt, new Date(String(req.query.to))));
    const where = filters.length ? and(...filters) : undefined;
    const items = await db.select({ id: auditLogs.id, actorUserId: auditLogs.actorUserId, actorName: users.name, action: auditLogs.action, entityType: auditLogs.entityType, entityId: auditLogs.entityId, requestId: auditLogs.requestId, ipAddress: auditLogs.ipAddress, userAgent: auditLogs.userAgent, changes: auditLogs.changes, createdAt: auditLogs.createdAt }).from(auditLogs).leftJoin(users, eq(users.id, auditLogs.actorUserId)).where(where).orderBy(desc(auditLogs.createdAt)).limit(limit).offset((page - 1) * limit);
    res.json({ status: true, data: { items, page, limit } });
  } catch (error) { console.error("Audit log fetch failed:", error); res.status(500).json({ status: false, message: "Unable to fetch audit logs" }); }
});
export default router;
