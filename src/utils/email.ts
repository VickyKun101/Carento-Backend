import nodemailer from "nodemailer";

const required = ["SMTP_HOST", "SMTP_PORT", "SMTP_USER", "SMTP_PASS", "SMTP_FROM"] as const;
export function emailConfigured() {
  return required.every((key) => Boolean(process.env[key]));
}

export async function sendVerificationCode(email: string, code: string, name: string) {
  if (!emailConfigured()) throw new Error("Email delivery is not configured. Set SMTP_HOST, SMTP_PORT, SMTP_USER, SMTP_PASS and SMTP_FROM in the backend .env file.");
  const transporter = nodemailer.createTransport({
    host: process.env.SMTP_HOST,
    port: Number(process.env.SMTP_PORT),
    secure: process.env.SMTP_SECURE === "true",
    auth: { 
    user: process.env.SMTP_USER, 
    pass: process.env.SMTP_PASS,
  },
  logger: true,
  debug: true,

  });
  
  await transporter.sendMail({
    from: process.env.SMTP_FROM,
    to: email,
    subject: "Verify your Carento email address",
    text: `Hello ${name}, your Carento verification code is ${code}. It expires in 10 minutes. If you did not request this, ignore this email.`,
    html: `<div style="font-family:Arial,sans-serif;max-width:560px;margin:auto;padding:32px;color:#172033"><div style="font-size:24px;font-weight:700;color:#16a34a">Carento</div><h2>Verify your email address</h2><p>Hello ${escapeHtml(name)},</p><p>Use this verification code to finish creating your Carento account:</p><div style="font-size:32px;letter-spacing:10px;font-weight:700;background:#f1f5f9;padding:18px;text-align:center;border-radius:12px">${code}</div><p>This code expires in <b>10 minutes</b>. You can request another code if it expires.</p><p style="color:#64748b;font-size:12px">If you did not request this, you can safely ignore this email.</p></div>`,
  });
}
function escapeHtml(value: string) { return value.replace(/[&<>"']/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]!)); }
