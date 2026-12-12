// import { and, eq, ne } from "drizzle-orm";
// import { randomUUID } from "node:crypto";
// import { db } from "../../db/index.js";
// import {
//   vehicleCategories,
//   vehicleMakes,
//   vehicleModels,
// } from "../../db/schema/vehicles.js";

// /* ---------- helpers ---------- */

// export class HttpError extends Error {
//   constructor(public status: number, message: string) {
//     super(message);
//   }
// }

// export const slugify = (value: string) =>
//   value
//     .toLowerCase()
//     .trim()
//     .replace(/[^a-z0-9]+/g, "-")
//     .replace(/^-+|-+$/g, "");

// // Validates name, builds a clean slug (from the slug field, else from the name)
// const clean = (name?: string, slug?: string) => {
//   const n = (name ?? "").trim();
//   if (!n) throw new HttpError(400, "Name is required");
//   const s = slugify(slug?.trim() || n);
//   if (!s) throw new HttpError(400, "Slug is invalid");
//   return { name: n, slug: s };
// };

// // `table` is typed loosely because all three tables share id + slug columns
// const assertSlugFree = async (table: any, slug: string, excludeId?: string) => {
//   const rows = await db
//     .select({ id: table.id })
//     .from(table)
//     .where(
//       excludeId
//         ? and(eq(table.slug, slug), ne(table.id, excludeId))
//         : eq(table.slug, slug),
//     )
//     .limit(1);
//   if (rows.length) throw new HttpError(409, `Slug "${slug}" is already in use`);
// };

// /* ---------- categories ---------- */

// export const addCategoryService = async (
//   name: string,
//   slug: string,
//   description?: string,
// ) => {
//   const v = clean(name, slug);
//   await assertSlugFree(vehicleCategories, v.slug);
//   const [row] = await db
//     .insert(vehicleCategories)
//     .values({ id: randomUUID(), ...v, description: description?.trim() ?? "" })
//     .returning();
//   return row;
// };

// export const getCategoryService = async () =>
//   db.select().from(vehicleCategories).orderBy(vehicleCategories.name);

// export const updateCategoryService = async (
//   id: string,
//   name: string,
//   slug: string,
//   description?: string,
// ) => {
//   const v = clean(name, slug);
//   await assertSlugFree(vehicleCategories, v.slug, id);
//   const [row] = await db
//     .update(vehicleCategories)
//     .set({ ...v, description: description?.trim() ?? "" })
//     .where(eq(vehicleCategories.id, id))
//     .returning();
//   if (!row) throw new HttpError(404, "Category not found");
//   return row;
// };

// export const deleteCategoryService = async (id: string) => {
//   const [row] = await db
//     .delete(vehicleCategories)
//     .where(eq(vehicleCategories.id, id))
//     .returning();
//   if (!row) throw new HttpError(404, "Category not found");
//   return row;
// };

// /* ---------- makes ---------- */

// export const createMakeService = async (name: string, slug?: string) => {
//   const v = clean(name, slug);
//   await assertSlugFree(vehicleMakes, v.slug);
//   const [row] = await db
//     .insert(vehicleMakes)
//     .values({ id: randomUUID(), ...v })
//     .returning();
//   return row;
// };

// export const getCarMakeService = async () =>
//   db.select().from(vehicleMakes).orderBy(vehicleMakes.name);

// export const updateMakeService = async (
//   id: string,
//   name: string,
//   slug?: string,
// ) => {
//   const v = clean(name, slug);
//   await assertSlugFree(vehicleMakes, v.slug, id);
//   const [row] = await db
//     .update(vehicleMakes)
//     .set(v)
//     .where(eq(vehicleMakes.id, id))
//     .returning();
//   if (!row) throw new HttpError(404, "Make not found");
//   return row;
// };

// export const deleteMakeService = async (id: string) => {
//   const [row] = await db
//     .delete(vehicleMakes)
//     .where(eq(vehicleMakes.id, id))
//     .returning();
//   if (!row) throw new HttpError(404, "Make not found");
//   return row;
// };

// /* ---------- models ---------- */

// type ModelInput = {
//   name: string;
//   slug?: string;
//   description?: string;
//   makeId: string;
//   categoryId?: string | null;
// };

// const cleanModel = (input: ModelInput) => {
//   const v = clean(input.name, input.slug);
//   if (!input.makeId) throw new HttpError(400, "Make is required");
//   return {
//     ...v,
//     description: input.description?.trim() ?? "",
//     makeId: input.makeId,
//     categoryId: input.categoryId || null, // "" from the form becomes null
//   };
// };

// export const createModelService = async (input: ModelInput) => {
//   const v = cleanModel(input);
//   await assertSlugFree(vehicleModels, v.slug);
//   const [row] = await db
//     .insert(vehicleModels)
//     .values({ id: randomUUID(), ...v })
//     .returning();
//   return row;
// };

// export const getModelsService = async () =>
//   db.select().from(vehicleModels).orderBy(vehicleModels.name);

// export const updateModelService = async (id: string, input: ModelInput) => {
//   const v = cleanModel(input);
//   await assertSlugFree(vehicleModels, v.slug, id);
//   const [row] = await db
//     .update(vehicleModels)
//     .set(v)
//     .where(eq(vehicleModels.id, id))
//     .returning();
//   if (!row) throw new HttpError(404, "Model not found");
//   return row;
// };

// export const deleteModelService = async (id: string) => {
//   const [row] = await db
//     .delete(vehicleModels)
//     .where(eq(vehicleModels.id, id))
//     .returning();
//   if (!row) throw new HttpError(404, "Model not found");
//   return row;
// };
