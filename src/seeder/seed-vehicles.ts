// Seeds sample vehicles + published rental/sale listings so the /vehicles page has data.
// Put this file in:  Backend\Carento\src\seeder\seed-vehicles.ts
// Run it from Backend\Carento:
//   npx tsx src/seeder/seed-vehicles.ts

import { and, eq, or } from "drizzle-orm";
import { db } from "../db/index.js";
import {
   rentalListings,
   saleListings,
   vehicleCategories,
   vehicleImages,
   vehicleMakes,
   vehicleModels,
   vehicles,
} from "../db/schema/index.js";

type SeedVehicle = {
   stockNumber: string;
   make: string;
   model: string;
   year: number;
   category: string; // slug from your vehicle_categories seed
   condition: "new" | "used" | "certified_pre_owned";
   transmission: string;
   fuelType: string;
   mileageKm: number;
   color: string;
   seats: number;
   description: string;
   image?: string; // paste a full image URL here (optional)
   rent?: {
      dailyRate: number;
      securityDeposit: number;
      rentalType: "self_drive" | "chauffeur";
      minimumRentalDays?: number;
   };
   sale?: { price: number };
};

const data: SeedVehicle[] = [
   // ----------------------------- FOR RENT -----------------------------
   {
      stockNumber: "CAR-0011",
      make: "Toyota", model: "Corolla", year: 2022, category: "mid-size-sedan",
      condition: "used", transmission: "automatic", fuelType: "petrol",
      mileageKm: 28000, color: "Silver", seats: 5,
      description: "Reliable and fuel-efficient sedan, ideal for city trips and business travel.",
      image: "https://images.unsplash.com/photo-1626072557464-90403d788e8d?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3Dv",
      rent: { dailyRate: 45000, securityDeposit: 50000, rentalType: "self_drive" },
   },
   {
      stockNumber: "CAR-001",
      make: "Honda", model: "CR-V", year: 2021, category: "compact-suv",
      condition: "used", transmission: "automatic", fuelType: "petrol",
      mileageKm: 41000, color: "White", seats: 5,
      description: "Comfortable compact SUV with generous cargo space.",
      image: "https://images.unsplash.com/photo-1658754648301-735619c44db1?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
      rent: { dailyRate: 65000, securityDeposit: 80000, rentalType: "self_drive" },
   },
   {
      stockNumber: "CAR-002",
      make: "Toyota", model: "Hilux", year: 2022, category: "pickup-truck",
      condition: "used", transmission: "manual", fuelType: "diesel",
      mileageKm: 36000, color: "Black", seats: 5,
      description: "Tough pickup for hauling, work projects and long-distance trips.",
      image: "https://images.unsplash.com/photo-1758393544230-1d3672e27d13?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
      rent: { dailyRate: 85000, securityDeposit: 100000, rentalType: "self_drive" },
   },
   {
      stockNumber: "CAR-003",
      make: "Toyota", model: "Sienna", year: 2021, category: "minivan",
      condition: "used", transmission: "automatic", fuelType: "petrol",
      mileageKm: 33000, color: "Grey", seats: 7,
      description: "Spacious family van with comfortable seating for up to seven.",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRIsGyANNMkmWRo-NDCyzbkPkqMC65v-Pb_1Q&s",
      rent: { dailyRate: 95000, securityDeposit: 100000, rentalType: "self_drive" },
   },
   {
      stockNumber: "CAR-004",
      make: "Mercedes-Benz", model: "E-Class", year: 2021, category: "luxury-sedan",
      condition: "certified_pre_owned", transmission: "automatic", fuelType: "petrol",
      mileageKm: 22000, color: "Black", seats: 5,
      description: "Executive sedan with a professional chauffeur for events and corporate travel.",
      image: "https://images.unsplash.com/photo-1652453822986-04f70788b118?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
      rent: { dailyRate: 150000, securityDeposit: 0, rentalType: "chauffeur" },
   },
   {
      stockNumber: "CAR-005",
      make: "Lexus", model: "RX 350", year: 2022, category: "luxury-suv",
      condition: "certified_pre_owned", transmission: "automatic", fuelType: "petrol",
      mileageKm: 18000, color: "Pearl White", seats: 5,
      description: "Premium SUV that combines space, power and first-class comfort.",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRzO7PWUd_w25lc47MlReyUioH3YAeH9pmbd9V5uq3vDIK2fslo68js91hW&s=10",
      rent: { dailyRate: 180000, securityDeposit: 200000, rentalType: "self_drive", minimumRentalDays: 2 },
   },

   // ----------------------------- FOR SALE -----------------------------
   {
      stockNumber: "CAR-006",
      make: "Toyota", model: "Camry", year: 2020, category: "mid-size-sedan",
      condition: "used", transmission: "automatic", fuelType: "petrol",
      mileageKm: 52000, color: "Blue", seats: 5,
      description: "Well-maintained Camry with full service history.",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_fI_8dAC1Vy2yitq5SOvwwg1hg2c-0Y_ys-7rxSIGOwHb89anjtQpbL7z&s=10",
      sale: { price: 14500000 },
   },
   {
      stockNumber: "CAR-007",
      make: "Lexus", model: "ES 350", year: 2021, category: "luxury-sedan",
      condition: "certified_pre_owned", transmission: "automatic", fuelType: "petrol",
      mileageKm: 30000, color: "Grey", seats: 5,
      description: "Smooth, quiet luxury sedan, certified and inspected.",
      image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSf-rAexf2komct-tgwUijZ8dLwOCznV8UUbtFZ37iAqmIBuZghHo1SjbQ8&s=10",
      sale: { price: 28000000 },
   },
   {
      stockNumber: "CAR-008",
      make: "Mercedes-Benz", model: "GLE 450", year: 2022, category: "luxury-suv",
      condition: "used", transmission: "automatic", fuelType: "petrol",
      mileageKm: 15000, color: "Black", seats: 5,
      description: "Powerful and refined luxury SUV with a full feature pack.",
      image: "https://images.unsplash.com/photo-1732427244178-bde7a633d09e?w=800&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
      sale: { price: 62000000 },
   },
   {
      stockNumber: "CAR-009",
      make: "Ford", model: "Mustang GT", year: 2023, category: "sports-car",
      condition: "new", transmission: "automatic", fuelType: "petrol",
      mileageKm: 0, color: "Red", seats: 4,
      description: "Brand new V8 coupe built for an exciting driving experience.",
      image: "https://images.unsplash.com/photo-1547744152-14d985cb937f?q=80&w=870&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
      sale: { price: 75000000 },
   },
   // new added

    {
         stockNumber: "CAR-0010",
         make: "Toyota", model: "Hiace", year: 2022, category: "passenger-van",
         condition: "used", transmission: "manual", fuelType: "petrol",
         mileageKm: 34000, color: "White", seats: 14,
         description: "Roomy 14-seater bus for group trips, tours and team transport.",
         image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTS190B_A0ddvGzLzRybR69MYoIsV60rF3Pnm-1AACdqQ&s=10",
         rent: { dailyRate: 120000, securityDeposit: 150000, rentalType: "self_drive" },
      },
      {
         stockNumber: "CAR-0011",
         make: "Hyundai", model: "Elantra", year: 2022, category: "compact",
         condition: "used", transmission: "automatic", fuelType: "petrol",
         mileageKm: 26000, color: "Silver", seats: 5,
         description: "Economical, easy-to-drive compact sedan for daily city use.",
         image: "https://d2v1gjawtegg5z.cloudfront.net/posts/preview_images/000/014/729/original/2023_Hyundai_Elantra.jpg?1696952078",
         rent: { dailyRate: 40000, securityDeposit: 40000, rentalType: "self_drive" },
      },
      {
         stockNumber: "CAR-0012",
         make: "Toyota", model: "Land Cruiser Prado", year: 2021, category: "mid-size-suv",
         condition: "used", transmission: "automatic", fuelType: "diesel",
         mileageKm: 52000, color: "Black", seats: 7,
         description: "Capable seven-seat SUV that handles city streets and long roads with ease.",
         image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSTkBTAQXBD45gey6vD6lauQ6gspodvSCR11LtJ7VKjgw&s=10",
         rent: { dailyRate: 130000, securityDeposit: 150000, rentalType: "self_drive" },
      },
      {
         stockNumber: "CAR-0013",
         make: "Tesla", model: "Model 3", year: 2022, category: "electric-vehicles",
         condition: "used", transmission: "automatic", fuelType: "electric",
         mileageKm: 20000, color: "Pearl White", seats: 5,
         description: "Quiet, fast and zero-emission electric sedan with low running costs.",
         image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtGDbc0WWflJD1DRmmtt3J5BLdRQdgMpfndOhB-UZ-6g&s=10",
         rent: { dailyRate: 140000, securityDeposit: 150000, rentalType: "self_drive" },
      },
      {
         stockNumber: "CAR-0014",
         make: "Mercedes-Benz", model: "S-Class", year: 2022, category: "chauffeur-driven",
         condition: "certified_pre_owned", transmission: "automatic", fuelType: "petrol",
         mileageKm: 15000, color: "Black", seats: 5,
         description: "Flagship luxury sedan with a professional chauffeur for VIP and corporate travel.",
         image: "https://i.ytimg.com/vi/KkHcu_JqJMI/maxresdefault.jpg",
         rent: { dailyRate: 250000, securityDeposit: 0, rentalType: "chauffeur" },
      },
      {
         stockNumber: "CAR-0015",
         make: "Toyota", model: "Land Cruiser V8", year: 2020, category: "full-size-suv",
         condition: "used", transmission: "automatic", fuelType: "petrol",
         mileageKm: 61000, color: "White", seats: 8,
         description: "Full-size SUV with seating for eight and plenty of cargo space.",
         image: "https://images.squarespace-cdn.com/content/v1/5aac1f6a5cfd796d520a4a7a/8fee8819-6ee3-4ed7-ab9d-0346efbec7d4/DSC04071.jpg?format=2500w",
         rent: { dailyRate: 220000, securityDeposit: 250000, rentalType: "self_drive", minimumRentalDays: 2 },
      },
      {
         stockNumber: "CAR-0016",
         make: "Mini", model: "Cooper Convertible", year: 2021, category: "convertible",
         condition: "used", transmission: "automatic", fuelType: "petrol",
         mileageKm: 24000, color: "Red", seats: 4,
         description: "Fun open-top car for scenic drives and weekend getaways.",
         image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRn7VCmA5R11b7m32D6NtDOowPECz5qs5R1Q64xvajRVA&s=10",
         rent: { dailyRate: 110000, securityDeposit: 120000, rentalType: "self_drive" },
      },

      {
         stockNumber: "CAR-0017",
         make: "Volkswagen", model: "Golf GTI", year: 2021, category: "hatchback",
         condition: "used", transmission: "automatic", fuelType: "petrol",
         mileageKm: 24000, color: "Grey", seats: 5,
         description: "Sporty hot hatch that is practical enough for every day.",
         image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQFMuNI2dAsx6sZ4dzC6oQTSZuaYqWKLsThqmR1ilevuPoPx7q9xkGzaGBf&s=10",
         sale: { price: 22000000 },
      },
      {
         stockNumber: "CAR-0018",
         make: "Ford", model: "Ranger", year: 2022, category: "pickup-truck",
         condition: "used", transmission: "automatic", fuelType: "diesel",
         mileageKm: 29000, color: "Blue", seats: 5,
         description: "Strong double-cab pickup built for work and weekend adventures.",
         image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR07N6DCuTT4DwK-qV7BBUpd1X6Gt7AvDT4n_scqV58_JYTuEi57lki1IlV&s=10",
         sale: { price: 38000000 },
      },
      {
         stockNumber: "CAR-0019",
         make: "BMW", model: "3 Series", year: 2021, category: "executive",
         condition: "certified_pre_owned", transmission: "automatic", fuelType: "petrol",
         mileageKm: 27000, color: "White", seats: 5,
         description: "Refined executive sedan that is certified, inspected and ready to drive.",
         image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdRADvV8ssfqw1t_t_vTzUXjBg5yJAPXOeaReozSh7xJc41OAf3Ze10dDu&s=10",
         sale: { price: 26000000 },
      },
      {
         stockNumber: "CAR-0020",
         make: "Kia", model: "Sportage", year: 2022, category: "crossover",
         condition: "used", transmission: "automatic", fuelType: "petrol",
         mileageKm: 21000, color: "Red", seats: 5,
         description: "Stylish crossover with car-like handling and SUV practicality.",
         image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRUqSsQARLUr0No1a2c0W8GSWMDJvShthjV4WWJeaI7IY8HCCYN25p-khEf&s=10",
         sale: { price: 21000000 },
      },
      {
         stockNumber: "CAR-0021",
         make: "Toyota", model: "Prius", year: 2020, category: "hybrid",
         condition: "used", transmission: "automatic", fuelType: "hybrid",
         mileageKm: 47000, color: "Silver", seats: 5,
         description: "Very fuel-efficient hybrid with low running costs.",
         image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOLrx2h3uRU8_H3CAy0PA8EQ8gqghbXn5PmLuVDTlkPg&s=10",
         sale: { price: 12800000 },
      },
      {
         stockNumber: "CAR-0022",
         make: "Lamborghini", model: "Huracan", year: 2022, category: "supercar",
         condition: "used", transmission: "automatic", fuelType: "petrol",
         mileageKm: 6000, color: "Orange", seats: 2,
         description: "Exotic V10 supercar for those who want to make a statement.",
         image: "https://www.lamborghini.com/sites/it-en/files/DAM/lamborghini/facelift_2019/model_detail/huracan/evo/2022/10_06/over/hura_evo_over_01_m.jpg",
         sale: { price: 380000000 },
      },
      {
         stockNumber: "CAR-0023",
         make: "Land Rover", model: "Defender 110", year: 2022, category: "off-road-4x4",
         condition: "used", transmission: "automatic", fuelType: "diesel",
         mileageKm: 18000, color: "Green", seats: 5,
         description: "Legendary off-roader that is equally at home on tough terrain and city streets.",
         image: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR1XYplwW2aYfC6FCimJ7bUuf7OLyvSzi6KPekUyzebVAfVm9ftEA7Hu7U&s=10",
         sale: { price: 95000000 },
      },
   ]; 

/* ------------------------------ helpers ------------------------------ */

const slugify = (s: string) =>
   s.toLowerCase().replace(/[^a-z0-9]+/g, "-").replace(/(^-|-$)/g, "");

async function ensureMake(name: string) {
   const slug = slugify(name);
   await db.insert(vehicleMakes).values({ name, slug }).onConflictDoNothing();
   const [row] = await db
      .select()
      .from(vehicleMakes)
      .where(or(eq(vehicleMakes.name, name), eq(vehicleMakes.slug, slug)));
   if (!row) throw new Error(`Could not find or create vehicle make: ${name}`);
   return row;
}

async function ensureModel(makeId: string, name: string) {
   const slug = slugify(name);
   await db.insert(vehicleModels).values({ makeId, name, slug }).onConflictDoNothing();
   const [row] = await db
      .select()
      .from(vehicleModels)
      .where(
         and(
            eq(vehicleModels.makeId, makeId),
            or(eq(vehicleModels.name, name), eq(vehicleModels.slug, slug)),
         ),
      );
   if (!row) throw new Error(`Could not find or create vehicle model: ${name}`);
   return row;
}

/* -------------------------------- seed -------------------------------- */

async function seed() {
   let created = 0;

   for (let i = 0; i < data.length; i++) {
      const v = data[i];
      if (!v) continue;
      const stockNumber = `CAR-${String(i + 1).padStart(4, "0")}`;
      const title = `${v.make} ${v.model} ${v.year}`;

      const make = await ensureMake(v.make);
      const model = await ensureModel(make.id, v.model);
      const [category] = await db
         .select()
         .from(vehicleCategories)
         .where(eq(vehicleCategories.slug, v.category));
      if (!category) console.warn(`  ! category "${v.category}" not found, leaving it empty`);

      // Vehicle (skip if this stock number already exists)
      let [vehicle] = await db
         .select()
         .from(vehicles)
         .where(eq(vehicles.stockNumber, stockNumber));
      if (!vehicle) {
         [vehicle] = await db
            .insert(vehicles)
            .values({
               stockNumber,
               makeId: make.id,
               modelId: model.id,
               categoryId: category?.id ?? null,
               condition: v.condition,
               year: v.year,
               transmission: v.transmission,
               fuelType: v.fuelType,
               mileageKm: v.mileageKm,
               color: v.color,
               seats: v.seats,
               description: v.description,
            })
            .returning();
         if (!vehicle) {
            throw new Error(`Could not find or create vehicle: ${stockNumber}`);
         }
         created++;
      }

      // Primary image (only if you pasted a URL)
      if (v.image) {
         const existing = await db
            .select({ id: vehicleImages.id })
            .from(vehicleImages)
            .where(eq(vehicleImages.vehicleId, vehicle.id));
         if (!existing.length) {
            await db.insert(vehicleImages).values({
               vehicleId: vehicle.id,
               storageKey: v.image,
               altText: title,
               isPrimary: true,
            });
         }
      }

      const slugBase = `${slugify(title)}-${stockNumber.toLowerCase()}`;

      if (v.rent) {
         await db
            .insert(rentalListings)
            .values({
               vehicleId: vehicle.id,
               slug: `${slugBase}-for-rent`,
               title,
               description: v.description,
               rentalType: v.rent.rentalType,
               dailyRate: String(v.rent.dailyRate),
               securityDeposit: String(v.rent.securityDeposit),
               minimumRentalDays: v.rent.minimumRentalDays ?? 1,
               status: "published",
               publishedAt: new Date(),
            })
            .onConflictDoNothing();
      }

      if (v.sale) {
         await db
            .insert(saleListings)
            .values({
               vehicleId: vehicle.id,
               slug: `${slugBase}-for-sale`,
               title,
               description: v.description,
               askingPrice: String(v.sale.price),
               status: "published",
               publishedAt: new Date(),
            })
            .onConflictDoNothing();
      }

      console.log(`  ✓ ${title} (${stockNumber})`);
   }

   console.log(`Done. ${created} new vehicle(s) created.`);
   process.exit(0);
}

seed().catch((err) => {
   console.error("Seeding failed:", err);
   process.exit(1);
});
