// ADD to db/schema/vehicles.ts (next to vehicleCategories and vehicleMakes).
// I couldn't see your schema file, so this assumes drizzle pg-core and text ids.
// Match the id column type to your existing tables (text vs uuid).
// import { pgTable, text, timestamp } from "drizzle-orm/pg-core";

// export const vehicleModels = pgTable("vehicle_models", {
//   id: text("id").primaryKey(),
//   name: text("name").notNull(),
//   slug: text("slug").notNull().unique(),
//   description: text("description").notNull().default(""),
//   makeId: text("make_id")
//     .notNull()
//     .references(() => vehicleMakes.id, { onDelete: "restrict" }),
//   categoryId: text("category_id").references(() => vehicleCategories.id, {
//     onDelete: "set null",
//   }),
//   createdAt: timestamp("created_at").defaultNow().notNull(),
// });
