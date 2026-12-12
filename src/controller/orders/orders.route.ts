import { Router } from "express";
// Your existing JWT middleware (check the file name matches).
import { authenticate } from "../../middleware/auth.middleware.js";
import * as c from "./orders.controller.js";

const orderRouter: Router = Router();

orderRouter.use(authenticate);

orderRouter.post("/rent", c.rent);
orderRouter.post("/buy", c.buy);
orderRouter.post("/rentals/:id/pay", c.payRental);
orderRouter.post("/sales/:id/pay", c.paySale);
orderRouter.get("/me", c.myOrders);

export default orderRouter;
