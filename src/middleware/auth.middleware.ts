// import {type Response, type Request, type NextFunction } from "express";
// import jwt from "jsonwebtoken"; 

// interface AuthPayload {
//     id: string
//     email: string
//     role: string
// }
// export interface AuthRequest extends Request{
//     user?: AuthPayload
// }
// export const authenticate = (
//      req:AuthRequest,
//     res:Response,
//     next:NextFunction,
// )=>{
//     const authorization = req.headers.authorization;
//     if(!authorization || typeof authorization !== "string"){
//         return res.status(401).json({
//             success: false,
//             message: "Authentification required"
//         })
//     }
//     const [type, token] = authorization.split(" ");

//     if(type !== "Bearer" || !token){
//         return res.status(401).json({
//             success: false,
//             message: "Invalid Authentification Header"
//         })
//     }

//     try {
//         const decoded = jwt.verify(
//             token,
//             process.env.JWT_SECRET!
//         )as AuthPayload
//         req.user = decoded;
//         next();
        
//     } catch (error:any) {
//         console.error("JWT verify failec:", error.name, "-", error.message);
//         return res.status(401).json({
//             success: false,
//             message: "Invalid or expired token"
//         });
//     }
// }

import { type Response, type Request, type NextFunction } from "express";
import jwt from "jsonwebtoken";
import { createHash } from "node:crypto";
import { and, eq, gt, isNull } from "drizzle-orm";
import { db } from "../db/index.js";
import { userSessions } from "../db/schema/index.js";

interface AuthPayload { id: string; email: string; role: string }
export interface AuthRequest extends Request { user?: AuthPayload; authToken?: string }
export const authenticate = async (req: AuthRequest, res: Response, next: NextFunction) => {
  const authorization = req.headers.authorization;
  if (!authorization || typeof authorization !== "string") return res.status(401).json({ success: false, message: "Authentication required" });
  const [type, token] = authorization.split(" ");
  if (type !== "Bearer" || !token) return res.status(401).json({ success: false, message: "Invalid authentication header" });
  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET!) as AuthPayload;
    const tokenHash = createHash("sha256").update(token).digest("hex");
    const [session] = await db.select({ id: userSessions.id }).from(userSessions).where(and(eq(userSessions.tokenHash, tokenHash), eq(userSessions.userId, decoded.id), isNull(userSessions.revokedAt), gt(userSessions.expiresAt, new Date()))).limit(1);
    if (!session) return res.status(401).json({ success: false, message: "Session expired or revoked. Please sign in again." });
    req.user = decoded; req.authToken = token; next();
  } catch (error: any) {
    console.error("JWT verification failed:", error.name, "-", error.message);
    return res.status(401).json({ success: false, message: "Invalid or expired token" });
  }
};
