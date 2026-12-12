

import { Router } from "express";
import { authenticate } from "../../middleware/auth.middleware.js";
import { requireAdmin } from "../../middleware/admin.middleware.js";
import { CreateUserController, LoginUserController, RegisterUserController, VerifyRegistrationController, ResendRegistrationCodeController, LogoutUserController } from "./auth.controller.js";

const loginRouter: Router = Router();
loginRouter.post("/create", authenticate, requireAdmin, CreateUserController);
loginRouter.post("/login", LoginUserController);
loginRouter.post("/logout", authenticate, LogoutUserController);
loginRouter.post("/register", RegisterUserController);
loginRouter.post("/verify-registration", VerifyRegistrationController);
loginRouter.post("/resend-registration-code", ResendRegistrationCodeController);
export default loginRouter;
