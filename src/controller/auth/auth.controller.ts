

import type { Response, Request } from "express";
import { eq } from "drizzle-orm";
import { createHash, randomInt, timingSafeEqual } from "node:crypto";
import * as bcrypt from "bcrypt";
import { db } from "../../db/index.js";
import { customerProfiles, pendingRegistrations, userSessions, users } from "../../db/schema/index.js";
import { CreateUserService, getUser } from "./auth.service.js";
import { generateToken } from "../../utils/jwt.js";
import { sendVerificationCode } from "../../utils/email.js";

const normalizeEmail = (value: unknown) => String(value ?? "").trim().toLowerCase();
const hashCode = (code: string) => createHash("sha256").update(code).digest("hex");
const validEmail = (email: string) => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);

export const CreateUserController = async (req: Request, res: Response) => {
  try {
    const userExist = await getUser(req.body?.email);
    if (userExist) return res.status(409).send({ message: "User with email address already exists", status: false });
    const user = await CreateUserService({ ...req.body, emailVerifiedAt: new Date() });
    return res.status(201).send({ message: "User created successfully", data: user, status: true });
  } catch (error: any) {
    return res.status(500).send({ message: error.message, status: false });
  }
};

export const RegisterUserController = async (req: Request, res: Response) => {
  try {
    const name = String(req.body?.name ?? "").trim();
    const email = normalizeEmail(req.body?.email);
    const password = String(req.body?.password ?? "");
    const phone = req.body?.phone ? String(req.body.phone).trim() : null;
    if (!name || !email || !password) return res.status(400).json({ status: false, message: "Name, email and password are required" });
    if (!validEmail(email)) return res.status(400).json({ status: false, message: "Enter a valid email address" });
    if (password.length < 8) return res.status(400).json({ status: false, message: "Password must be at least 8 characters" });
    if (name.length > 100) return res.status(400).json({ status: false, message: "Name is too long" });
    if (await getUser(email)) return res.status(409).json({ status: false, message: "An account with this email already exists" });

    const [pending] = await db.select().from(pendingRegistrations).where(eq(pendingRegistrations.email, email)).limit(1);
    if (pending && Date.now() - +pending.lastSentAt < 60_000) {
      return res.status(429).json({ status: false, message: "Please wait 60 seconds before requesting another code" });
    }
    const code = String(randomInt(0, 1_000_000)).padStart(6, "0");
    const passwordHash = await bcrypt.hash(password, 12);
    const now = new Date();
    const values = { name, email, phone, passwordHash, otpHash: hashCode(code), expiresAt: new Date(now.getTime() + 10 * 60_000), lastSentAt: now, attempts: 0 };
    if (pending) await db.update(pendingRegistrations).set(values).where(eq(pendingRegistrations.id, pending.id));
    else await db.insert(pendingRegistrations).values(values);

    try {
      await sendVerificationCode(email, code, name);
    } catch (mailError) {
      await db.delete(pendingRegistrations).where(eq(pendingRegistrations.email, email));
      console.error("OTP email delivery failed:", mailError);
      return res.status(503).json({ status: false, message: "We could not send the verification email. Please try again later." });
    }
    return res.status(200).json({ status: true, message: "A verification code has been sent to your email address", data: { email, expiresInSeconds: 600, resendAfterSeconds: 60 } });
  } catch (error) {
    console.error("Registration start failed:", error);
    return res.status(500).json({ status: false, message: "Unable to start registration" });
  }
};

// Step 2: only a valid, unexpired code creates the account.
export const VerifyRegistrationController = async (req: Request, res: Response) => {
  try {
    const email = normalizeEmail(req.body?.email);
    const code = String(req.body?.code ?? "").trim();
    if (!validEmail(email) || !/^\d{6}$/.test(code)) return res.status(400).json({ status: false, message: "Enter the email address and six-digit verification code" });
    const [pending] = await db.select().from(pendingRegistrations).where(eq(pendingRegistrations.email, email)).limit(1);
    if (!pending) return res.status(404).json({ status: false, message: "Registration not found. Please register again." });
    if (+pending.expiresAt <= Date.now()) {
      await db.delete(pendingRegistrations).where(eq(pendingRegistrations.id, pending.id));
      return res.status(410).json({ status: false, message: "Your verification code has expired. Request a new one." });
    }
    if (pending.attempts >= 5) {
      await db.delete(pendingRegistrations).where(eq(pendingRegistrations.id, pending.id));
      return res.status(429).json({ status: false, message: "Too many incorrect attempts. Please register again." });
    }
    const supplied = Buffer.from(hashCode(code));
    const expected = Buffer.from(pending.otpHash);
    if (supplied.length !== expected.length || !timingSafeEqual(supplied, expected)) {
      await db.update(pendingRegistrations).set({ attempts: pending.attempts + 1 }).where(eq(pendingRegistrations.id, pending.id));
      return res.status(400).json({ status: false, message: `Incorrect code. ${4 - pending.attempts} attempt(s) remaining.` });
    }
    const user = await db.transaction(async (tx) => {
      const [created] = await tx.insert(users).values({ name: pending.name, email: pending.email, phone: pending.phone, passwordHash: pending.passwordHash, role: "user", status: "active", emailVerifiedAt: new Date() }).returning();
      if (!created) throw new Error("Account creation failed");
      await tx.insert(customerProfiles).values({ userId: created.id });
      await tx.delete(pendingRegistrations).where(eq(pendingRegistrations.id, pending.id));
      return created;
    });
    (req as any).user = { id: user.id, email: user.email, role: user.role };
    return res.status(201).json({ status: true, message: "Email verified. Your account has been created. You can now sign in.", data: { id: user.id, name: user.name, email: user.email, role: user.role } });
  } catch (error: any) {
    console.error("OTP verification failed:", error);
    if (error?.code === "23505") return res.status(409).json({ status: false, message: "An account with this email already exists" });
    return res.status(500).json({ status: false, message: "Unable to verify your email" });
  }
};

export const ResendRegistrationCodeController = async (req: Request, res: Response) => {
  try {
    const email = normalizeEmail(req.body?.email);
    const [pending] = await db.select().from(pendingRegistrations).where(eq(pendingRegistrations.email, email)).limit(1);
    if (!pending) return res.status(404).json({ status: false, message: "Registration not found. Please register again." });
    if (Date.now() - +pending.lastSentAt < 60_000) return res.status(429).json({ status: false, message: "Please wait before requesting another code" });
    const code = String(randomInt(0, 1_000_000)).padStart(6, "0");
    const now = new Date();
    try { await sendVerificationCode(email, code, pending.name); }
    catch (error) { console.error("OTP resend failed:", error); return res.status(503).json({ status: false, message: "Could not send a new code. Please try again." }); }
    await db.update(pendingRegistrations).set({ otpHash: hashCode(code), expiresAt: new Date(now.getTime() + 600_000), lastSentAt: now, attempts: 0 }).where(eq(pendingRegistrations.id, pending.id));
    return res.json({ status: true, message: "A new verification code has been sent", data: { expiresInSeconds: 600, resendAfterSeconds: 60 } });
  } catch (error) { console.error(error); return res.status(500).json({ status: false, message: "Unable to resend verification code" }); }
};

export const LoginUserController = async (req: Request, res: Response) => {
  try {
    const email = normalizeEmail(req.body?.email);
    const password = String(req.body?.password ?? "");
    if (!email || !password) return res.status(400).send({ message: "Email and password are required", status: false });
    const user = await getUser(email);
    if (!user || !user.passwordHash || !(await bcrypt.compare(password ?? "", user.passwordHash))) return res.status(401).send({ message: "Invalid user credentials", status: false });
    if (!user.emailVerifiedAt) return res.status(403).send({ message: "Please verify your email address before signing in", status: false, code: "EMAIL_NOT_VERIFIED" });
    (req as any).user = { id: user.id, email: user.email, role: user.role };
    const token = generateToken({ id: user.id, email: user.email, role: user.role });
    const tokenPayload = JSON.parse(Buffer.from(token.split(".")[1]!, "base64url").toString("utf8"));
    await db.insert(userSessions).values({ userId: user.id, tokenHash: hashCode(token), expiresAt: new Date(tokenPayload.exp * 1000) });
    await db.update(users).set({ lastLoginAt: new Date(), updatedAt: new Date() }).where(eq(users.id, user.id));
    return res.status(200).send({ message: "Login Successful", status: true, data: { user: { id: user.id, name: user.name, email: user.email, role: user.role }, token } });
  } catch (error: any) { console.error(error); return res.status(500).send({ message: "Unable to sign in", status: false }); }
};

export const LogoutUserController = async (req: Request, res: Response) => {
  try {
    const authorization = req.headers.authorization ?? "";
    const token = authorization.startsWith("Bearer ") ? authorization.slice(7) : "";
    if (token) await db.update(userSessions).set({ revokedAt: new Date() }).where(eq(userSessions.tokenHash, hashCode(token)));
    return res.json({ status: true, message: "Signed out successfully" });
  } catch (error) { console.error(error); return res.status(500).json({ status: false, message: "Unable to sign out" }); }
};
