import type { Request, Response, NextFunction } from "express";

// Your authenticate middleware sets req.user = { id, email, role }.

export function getAuthUser(req: Request): { id: string; role: string } {
   const u = (req as any).user;
   if (!u?.id) throw Object.assign(new Error("Unauthorized"), { status: 401 });
   return { id: u.id, role: u.role };
}

export function requireRole(...roles: string[]) {
   return (req: Request, res: Response, next: NextFunction) => {
      try {
         const user = getAuthUser(req);
         if (!roles.includes(user.role)) {
            return res.status(403).json({ status: false, message: "Forbidden" });
         }
         next();
      } catch (e: any) {
         res.status(e.status ?? 401).json({ status: false, message: e.message });
      }
   };
}

export const requireAdmin = requireRole("admin", "super_admin", "manager");
