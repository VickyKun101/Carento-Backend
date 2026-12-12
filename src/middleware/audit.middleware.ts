import type { Request, Response, NextFunction } from "express";
import { randomUUID } from "node:crypto";
import { db } from "../db/index.js";
import { auditLogs } from "../db/schema/index.js";
import type { AuthRequest } from "./auth.middleware.js";

function describe(req: Request): [string, string] {
  const path = req.originalUrl.split("?")[0] ?? "";
  if (path.includes("verify-registration")) return ["EMAIL_VERIFIED", "user"];
  if (path.endsWith("/login")) return ["USER_LOGIN", "user"];
  if (path.endsWith("/logout")) return ["USER_LOGOUT", "user"];
  if (path.endsWith("/register")) return ["REGISTRATION_OTP_REQUESTED", "pending_registration"];
  if (path.includes("/sales/") && path.endsWith("/status")) return ["TRANSACTION_STATUS_UPDATED", "transaction"];
  if (path.includes("/orders") && req.method === "POST") return ["CUSTOMER_ORDER_CREATED", "order"];
  if (path.includes("/cars") && req.method === "POST") return ["VEHICLE_CREATED", "vehicle"];
  if (path.includes("/cars") && req.method === "PATCH") return ["VEHICLE_UPDATED", "vehicle"];
  if (path.includes("/cars") && req.method === "DELETE") return ["VEHICLE_DELETED", "vehicle"];
  return [`${req.method}_${path.split("/").filter(Boolean).slice(-1)[0]?.toUpperCase() || "REQUEST"}`, "system"];
}

export function auditMiddleware(req: Request, res: Response, next: NextFunction) {
  const methods = ["POST", "PUT", "PATCH", "DELETE"];
  if (!methods.includes(req.method)) return next();
  const requestId = String(req.headers["x-request-id"] ?? randomUUID()).slice(0, 100);
  res.on("finish", () => {
    if (res.statusCode < 200 || (res.statusCode >= 300 && res.statusCode < 400)) return;
    const [action, entityType] = describe(req);
    const actor = (req as AuthRequest).user;
    const pathSegments = (req.originalUrl.split("?")[0] ?? "").split("/").filter(Boolean);
    const possibleId = pathSegments.find((part) => typeof part === "string" && /^[0-9a-f]{8}-[0-9a-f-]{27}$/i.test(part));
    void db.insert(auditLogs).values({
      actorUserId: actor?.id ?? null,
      action,
      entityType,
      entityId: possibleId ?? null,
      requestId,
      ipAddress: req.ip?.slice(0, 64) ?? null,
      userAgent: req.get("user-agent") ?? null,
      changes: { method: req.method, path: req.originalUrl.split("?")[0], statusCode: res.statusCode, outcome: res.statusCode < 300 ? "success" : "failed", ...(typeof req.body?.status === "string" ? { requestedStatus: req.body.status } : {}) },
    }).catch((error) => console.error("Audit log write failed:", error));
  });
  next();
}
