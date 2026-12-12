import { pgTable, varchar, timestamp, uuid, text } from "drizzle-orm/pg-core";

export const usersTable = pgTable("users", {
  id: uuid("id").primaryKey().defaultRandom(),
  name: varchar("name", { length: 100 }).notNull(),
  email: varchar("email", { length: 150 }).notNull().unique(),
  password: varchar("password", { length: 255 }).notNull(),
  role: varchar("role", { length: 50 }).default("user").notNull(),
  createdAt: timestamp("created_at").defaultNow().notNull(),
});

export type User = typeof usersTable.$inferSelect;
export type NewUser = typeof usersTable.$inferInsert;

// varchar is a string database datatype for ElementInternalsidentify different types of datatypes
// not null means it is required and cannot be left empty
// length is the maximum length of the string
// role is a string that can be used to define the user's role in the application, such as "admin" or "user" which is the default value for the role column
// bio is a text column that can be used to store additional information about the user, such as a short biography or description
