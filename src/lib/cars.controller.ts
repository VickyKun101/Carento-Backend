// import type { Request, Response } from "express";
// import {
//   HttpError,
//   addCategoryService,
//   getCategoryService,
//   updateCategoryService,
//   deleteCategoryService,
//   createMakeService,
//   getCarMakeService,
//   updateMakeService,
//   deleteMakeService,
//   createModelService,
//   getModelsService,
//   updateModelService,
//   deleteModelService,
// } from "./cars.service.js";

// // One place that turns errors into consistent { status, message } responses
// const fail = (res: Response, error: any) => {
//   if (error instanceof HttpError) {
//     return res.status(error.status).json({ status: false, message: error.message });
//   }
//   const code = error?.code ?? error?.cause?.code; // drizzle may wrap the pg error
//   if (code === "23505") {
//     return res.status(409).json({ status: false, message: "That record already exists" });
//   }
//   if (code === "23503") {
//     return res.status(409).json({
//       status: false,
//       message: "This record is linked to other records. Remove or reassign them first.",
//     });
//   }
//   console.error(error);
//   return res.status(500).json({ status: false, message: "Something went wrong" });
// };

// const ok = (res: Response, message: string, data?: unknown, code = 200) =>
//   res.status(code).json({ status: true, message, data });

// const idOf = (req: Request) => req.params.id as string;

// /* ---------- categories ---------- */

// export const CreateCarCategory = async (req: Request, res: Response) => {
//   try {
//     const { name, slug, description } = req.body;
//     const data = await addCategoryService(name, slug, description);
//     return ok(res, "Category added successfully", data, 201);
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// export const getAllCategory = async (_req: Request, res: Response) => {
//   try {
//     return ok(res, "Categories fetched", await getCategoryService());
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// export const UpdateCarCategory = async (req: Request, res: Response) => {
//   try {
//     const { name, slug, description } = req.body;
//     const data = await updateCategoryService(idOf(req), name, slug, description);
//     return ok(res, "Category updated successfully", data);
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// export const DeleteCarCategory = async (req: Request, res: Response) => {
//   try {
//     const data = await deleteCategoryService(idOf(req));
//     return ok(res, "Category deleted", data);
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// /* ---------- makes ---------- */

// export const CreateCarMakes = async (req: Request, res: Response) => {
//   try {
//     const { name, slug } = req.body;
//     const data = await createMakeService(name, slug);
//     return ok(res, "Car make created successfully", data, 201);
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// export const getAllCarMake = async (_req: Request, res: Response) => {
//   try {
//     return ok(res, "Makes fetched", await getCarMakeService());
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// export const UpdateCarMake = async (req: Request, res: Response) => {
//   try {
//     const { name, slug } = req.body;
//     const data = await updateMakeService(idOf(req), name, slug);
//     return ok(res, "Car make updated successfully", data);
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// export const DeleteCarMake = async (req: Request, res: Response) => {
//   try {
//     const data = await deleteMakeService(idOf(req));
//     return ok(res, "Car make deleted", data);
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// /* ---------- models ---------- */

// export const CreateCarModel = async (req: Request, res: Response) => {
//   try {
//     const data = await createModelService(req.body);
//     return ok(res, "Car model created successfully", data, 201);
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// export const getAllCarModels = async (_req: Request, res: Response) => {
//   try {
//     return ok(res, "Models fetched", await getModelsService());
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// export const UpdateCarModel = async (req: Request, res: Response) => {
//   try {
//     const data = await updateModelService(idOf(req), req.body);
//     return ok(res, "Car model updated successfully", data);
//   } catch (error) {
//     return fail(res, error);
//   }
// };

// export const DeleteCarModel = async (req: Request, res: Response) => {
//   try {
//     const data = await deleteModelService(idOf(req));
//     return ok(res, "Car model deleted", data);
//   } catch (error) {
//     return fail(res, error);
//   }
// };
