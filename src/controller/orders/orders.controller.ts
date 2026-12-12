import type { Request, Response } from "express";
import { getAuthUser } from "../../middleware/admin.middleware.js";
import * as service from "./orders.service.js";

// Same response shape your frontend helper expects: { status, message, data }
const run =
   (fn: (req: Request) => Promise<any>, message: string, code = 200) =>
   async (req: Request, res: Response) => {
      try {
         const data = await fn(req);
         res.status(code).json({ status: true, message, data });
      } catch (e: any) {
         console.error(e);
         res
            .status(e.status ?? 500)
            .json({ status: false, message: e.status ? e.message : "Server error" });
      }
   };

export const rent = run(
   (req) => service.createRental(getAuthUser(req).id, req.body),
   "Rental booking created",
   201,
);
export const buy = run(
   (req) => service.createSale(getAuthUser(req).id, req.body),
   "Order created",
   201,
);
export const payRental = run(
   (req) => service.payRental(getAuthUser(req).id, String(req.params.id)),
   "Payment successful",
);
export const paySale = run(
   (req) => service.paySale(getAuthUser(req).id, String(req.params.id)),
   "Payment successful",
);
export const myOrders = run(
   (req) => service.getMyOrders(getAuthUser(req).id),
   "Orders fetched",
);
