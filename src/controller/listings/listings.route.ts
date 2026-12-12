import { Router } from "express";
import { list } from "./listings.controller.js";

// Public: anyone can browse vehicles. Only ordering requires login.
const listingsRouter: Router = Router();

listingsRouter.get("/", list);

export default listingsRouter;
