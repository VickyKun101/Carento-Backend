import type { Request, Response } from "express";
import { getPublishedListings } from "./listings.service.js";

export const list = async (req: Request, res: Response) => {
   try {
      const type = typeof req.query.type === "string" ? req.query.type : undefined;
      const data = await getPublishedListings(type);
      res.json({ status: true, message: "Listings fetched", data });
   } catch (e) {
      console.error(e);
      res.status(500).json({ status: false, message: "Server error" });
   }
};
