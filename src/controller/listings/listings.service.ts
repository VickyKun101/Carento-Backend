import { and, desc, eq, notInArray } from "drizzle-orm";
import { db } from "../../db/index.js";
import {
   rentalListings,
   saleListings,
   vehicleCategories,
   vehicleImages,
   vehicleMakes,
   vehicleModels,
   vehicles,
} from "../../db/schema/index.js";

// Vehicle columns shared by both listing types.
const vehicleColumns = {
   vehicleId: vehicles.id,
   year: vehicles.year,
   transmission: vehicles.transmission,
   fuelType: vehicles.fuelType,
   mileageKm: vehicles.mileageKm,
   color: vehicles.color,
   seats: vehicles.seats,
   condition: vehicles.condition,
   make: vehicleMakes.name,
   model: vehicleModels.name,
   category: vehicleCategories.name,
   image: vehicleImages.storageKey,
};

export async function getPublishedListings(type?: string) {
   const wantRent = type !== "buy";
   const wantBuy = type !== "rent";

   const [rentals, sales] = await Promise.all([
      wantRent
         ? db
              .select({
                 listingId: rentalListings.id,
                 slug: rentalListings.slug,
                 title: rentalListings.title,
                 description: rentalListings.description,
                 rentalType: rentalListings.rentalType,
                 price: rentalListings.dailyRate,
                 securityDeposit: rentalListings.securityDeposit,
                 currency: rentalListings.currency,
                 minimumRentalDays: rentalListings.minimumRentalDays,
                 maximumRentalDays: rentalListings.maximumRentalDays,
                 createdAt: rentalListings.createdAt,
                 ...vehicleColumns,
              })
              .from(rentalListings)
              .innerJoin(vehicles, eq(vehicles.id, rentalListings.vehicleId))
              .innerJoin(vehicleMakes, eq(vehicleMakes.id, vehicles.makeId))
              .innerJoin(vehicleModels, eq(vehicleModels.id, vehicles.modelId))
              .leftJoin(vehicleCategories, eq(vehicleCategories.id, vehicles.categoryId))
              .leftJoin(
                 vehicleImages,
                 and(eq(vehicleImages.vehicleId, vehicles.id), eq(vehicleImages.isPrimary, true)),
              )
              .where(
                 and(
                    eq(rentalListings.status, "published"),
                    eq(vehicles.isActive, true),
                    notInArray(vehicles.operationalStatus, ["sold", "maintenance", "inactive"]),
                 ),
              )
              .orderBy(desc(rentalListings.createdAt))
         : [],
      wantBuy
         ? db
              .select({
                 listingId: saleListings.id,
                 slug: saleListings.slug,
                 title: saleListings.title,
                 description: saleListings.description,
                 price: saleListings.askingPrice,
                 currency: saleListings.currency,
                 createdAt: saleListings.createdAt,
                 ...vehicleColumns,
              })
              .from(saleListings)
              .innerJoin(vehicles, eq(vehicles.id, saleListings.vehicleId))
              .innerJoin(vehicleMakes, eq(vehicleMakes.id, vehicles.makeId))
              .innerJoin(vehicleModels, eq(vehicleModels.id, vehicles.modelId))
              .leftJoin(vehicleCategories, eq(vehicleCategories.id, vehicles.categoryId))
              .leftJoin(
                 vehicleImages,
                 and(eq(vehicleImages.vehicleId, vehicles.id), eq(vehicleImages.isPrimary, true)),
              )
              .where(
                 and(
                    eq(saleListings.status, "published"),
                    eq(vehicles.isActive, true),
                    eq(vehicles.operationalStatus, "available"),
                 ),
              )
              .orderBy(desc(saleListings.createdAt))
         : [],
   ]);

   return [
      ...rentals.map((r) => ({ ...r, type: "rent" as const })),
      ...sales.map((s) => ({ ...s, type: "buy" as const })),
   ].sort((a, b) => +b.createdAt - +a.createdAt);
}
