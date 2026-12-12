// import type { Request, Response } from "express";
// import * as service from "./sales.service.js";
// import type { SaleType } from "./sales.service.js";

// const run =
//    (fn: (req: Request) => Promise<any>, message: string) =>
//    async (req: Request, res: Response) => {
//       try {
//          const data = await fn(req);
//          res.json({ status: true, message, data });
//       } catch (e: any) {
//          console.error(e);
//          res
//             .status(e.status ?? 500)
//             .json({ status: false, message: e.status ? e.message : "Server error" });
//       }
//    };

// const asType = (v: unknown): SaleType => {
//    if (v !== "buy" && v !== "rent")
//       throw Object.assign(new Error("Type must be 'buy' or 'rent'"), { status: 400 });
//    return v;
// };

// export const list = run(
//    (req) =>
//       service.getSales({
//          type: req.query.type as string | undefined,
//          status: req.query.status as string | undefined,
//          search: req.query.search as string | undefined,
//          page: Number(req.query.page) || 1,
//          limit: Number(req.query.limit) || 20,
//       }),
//    "Sales fetched",
// );
// export const summary = run(() => service.getSummary(), "Summary fetched");
// export const detail = run(
//    (req) => service.getSaleDetail(asType(req.params.type), String(req.params.id)),
//    "Sale fetched",
// );
// export const setStatus = run(
//    (req) =>
//       service.updateStatus(
//          asType(req.params.type),
//          String(req.params.id),
//          String(req.body?.status),
//       ),
//    "Status updated",
// );

import type { Request, Response } from "express";
import * as service from "./sales.service.js";
import type { SaleType } from "./sales.service.js";
import type { AuthRequest } from "../../middleware/auth.middleware.js";

const run =
   (fn: (req: Request) => Promise<any>, message: string) =>
   async (req: Request, res: Response) => {
      try {
         const data = await fn(req);
         res.json({ status: true, message, data });
      } catch (e: any) {
         console.error(e);
         res
            .status(e.status ?? 500)
            .json({ status: false, message: e.status ? e.message : "Server error" });
      }
   };

const asType = (v: unknown): SaleType => {
   if (v !== "buy" && v !== "rent")
      throw Object.assign(new Error("Type must be 'buy' or 'rent'"), { status: 400 });
   return v;
};

export const list = run(
   (req) =>
      service.getSales({
         ...(req.query.type !== undefined && { type: String(req.query.type) }),
         ...(req.query.status !== undefined && { status: String(req.query.status) }),
         ...(req.query.search !== undefined && { search: String(req.query.search) }),
         page: Number(req.query.page) || 1,
         limit: Number(req.query.limit) || 20,
      }),
   "Sales fetched",
);
export const summary = run(() => service.getSummary(), "Summary fetched");
export const detail = run(
   (req) => service.getSaleDetail(asType(req.params.type), String(req.params.id)),
   "Sale fetched",
);
export const setStatus = run(
   (req) =>
      service.updateStatus(
         asType(req.params.type),
         String(req.params.id),
         String(req.body?.status),
      ),
   "Status updated",
);
