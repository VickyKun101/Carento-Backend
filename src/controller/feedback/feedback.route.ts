import { Router } from "express";
import nodemailer from "nodemailer";

const COMPANY_EMAIL = process.env.FEEDBACK_EMAIL || "oshvic100@gmail.com";
const feedbackRouter: Router = Router();
const lastSent = new Map<string, number>(); // simple anti-spam

feedbackRouter.post("/", async (req, res) => {
  const name = String(req.body?.name ?? "").replace(/\s+/g, " ").trim().slice(0, 100);
  const contact = String(req.body?.contact ?? "").trim().slice(0, 150);
  const message = String(req.body?.message ?? "").trim().slice(0, 2000);
  const isEmail = /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(contact);
  if (!name || !message || !(isEmail || /^\+?[\d\s-]{7,20}$/.test(contact)))
    return res.status(400).json({ status: false, message: "Enter your name, a valid email or phone number, and a message." });

  const ip = req.ip ?? "";
  if (Date.now() - (lastSent.get(ip) ?? 0) < 60_000)
    return res.status(429).json({ status: false, message: "Please wait a minute before sending another message." });

  try {
    const transporter = nodemailer.createTransport({
      host: process.env.SMTP_HOST,
      port: Number(process.env.SMTP_PORT),
      secure: process.env.SMTP_SECURE === "true",
      auth: { user: process.env.SMTP_USER, pass: process.env.SMTP_PASS },
    });
    await transporter.sendMail({
      from: process.env.SMTP_FROM,
      to: COMPANY_EMAIL,
      ...(isEmail ? { replyTo: contact } : {}),
      subject: `Carento feedback from ${name}`,
      text: `Name: ${name}\nContact: ${contact}\n\n${message}`,
    });
    lastSent.set(ip, Date.now());
    return res.json({ status: true, message: "Your message has been sent." });
  } catch (error) {
    console.error("Feedback email failed:", error);
    return res.status(503).json({ status: false, message: "Your message was not sent. Please try again." });
  }
});

export default feedbackRouter;
