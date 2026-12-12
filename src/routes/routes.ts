import orderRouter from "../controller/orders/orders.route.js"
import salesRouter from "../controller/sales/sales.route.js"
import listingsRouter from "../controller/listings/listings.route.js";

import { Router} from "express";
import loginRouter from "../controller/auth/auth.routes.js";
import carRouter from "../controller/cars/cars.route.js";
const router:Router = Router();

router.use('/auth', loginRouter);
router.use('/cars', carRouter)
router.use('/orders', orderRouter)
router.use('/sales', salesRouter)
router.use('/listings', listingsRouter)

export default router;