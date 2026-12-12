import { Router } from "express";
import { and, desc, eq, isNull } from "drizzle-orm";
import { authenticate, type AuthRequest } from "../../middleware/auth.middleware.js";
import { db } from "../../db/index.js";
import { notifications } from "../../db/schema/index.js";
const router:Router = Router();
router.use(authenticate);
router.get("/", async (req, res) => {
  try {
    const userId = (req as AuthRequest).user!.id;
    const items = await db.select().from(notifications).where(eq(notifications.userId, userId)).orderBy(desc(notifications.createdAt)).limit(50);
    res.json({ status: true, data: { items, unreadCount: items.filter((x) => !x.readAt).length } });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to load notifications" }); }
});
router.patch("/:id/read", async (req, res) => {
  try {
    const userId = (req as AuthRequest).user!.id;
    const [row] = await db.update(notifications).set({ readAt: new Date() }).where(and(eq(notifications.id, String(req.params.id)), eq(notifications.userId, userId), isNull(notifications.readAt))).returning();
    if (!row) return res.status(404).json({ status: false, message: "Notification not found" });
    res.json({ status: true, data: row });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to update notification" }); }
});
router.patch("/read-all", async (req, res) => {
  try {
    const userId = (req as AuthRequest).user!.id;
    await db.update(notifications).set({ readAt: new Date() }).where(and(eq(notifications.userId, userId), isNull(notifications.readAt)));
    res.json({ status: true, message: "All notifications marked as read" });
  } catch (error) { console.error(error); res.status(500).json({ status: false, message: "Unable to update notifications" }); }
});
export default router;
