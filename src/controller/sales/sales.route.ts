import { Router } from "express";
// Your existing JWT middleware (check the file name matches).
import { authenticate } from "../../middleware/auth.middleware.js";
import { requireAdmin } from "../../middleware/admin.middleware.js";
import * as c from "./sales.controller.js";

const salesRouter: Router = Router();

salesRouter.use(authenticate, requireAdmin);

salesRouter.get("/", c.list);
salesRouter.get("/summary", c.summary); // must stay above /:type/:id
salesRouter.get("/:type/:id", c.detail); // type = buy | rent
salesRouter.patch("/:type/:id/status", c.setStatus);

export default salesRouter;
