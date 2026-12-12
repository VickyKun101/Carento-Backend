
import { users } from "../../db/schema/identity.js";
import { db } from "../../db/index.js"
import { eq } from "drizzle-orm";
import * as bcrypt from "bcrypt"

export const CreateUserService = async (data: any) => {
  try {
    const passwordHash = await bcrypt.hash(data.password, 12);
    const [newUser] = await db.insert(users).values({
      name: String(data.name).trim(),
      email: String(data.email).trim().toLowerCase(),
      phone: data.phone ?? null,
      role: data.role ?? "user",
      status: data.status ?? "active",
      passwordHash,
      emailVerifiedAt: data.emailVerifiedAt ?? null,
    }).returning();
    if (!newUser) throw new Error("User creation failed");
    return { id: newUser.id, name: newUser.name, email: newUser.email, role: newUser.role };
  } catch (error) { console.error(error); throw error; }
};

export const getUser = async(email:string)=>{
      try {
            const [User] = await db.select().from(users).where(eq(users.email, email)).limit(1)
            return User
      } catch (error) {
          console.error(error)  
          throw error
      }
}