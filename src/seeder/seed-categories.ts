// Seed script: inserts 30 car categories into vehicle_categories.
// Adjust the two imports below to match your project, then run:
//   npx tsx src/seeder/seed-categories.ts

import { db } from "../db/index.js"; // <-- your Drizzle db instance
import { vehicleCategories } from "../db/schema/index.js"; // <-- your vehicle_categories table export

const categories = [
  { name: "Economy", slug: "economy", description: "Budget-friendly, fuel-efficient cars that are ideal for daily city trips." },
  { name: "Compact", slug: "compact", description: "Small, easy-to-park cars that are great for solo travelers and couples." },
  { name: "Hatchback", slug: "hatchback", description: "Practical, nimble cars with flexible cargo space for city and short trips." },
  { name: "Mid-Size Sedan", slug: "mid-size-sedan", description: "Comfortable and reliable sedans that suit both business and leisure." },
  { name: "Full-Size Sedan", slug: "full-size-sedan", description: "Spacious sedans with generous legroom for longer journeys." },
  { name: "Executive", slug: "executive", description: "Refined sedans for professionals who want comfort and a polished image." },
  { name: "Luxury Sedan", slug: "luxury-sedan", description: "Top-tier comfort, premium interiors and advanced features for special trips." },
  { name: "Premium", slug: "premium", description: "High-end vehicles with upscale features at a step above standard rates." },
  { name: "Coupe", slug: "coupe", description: "Stylish two-door cars that balance sporty looks with everyday comfort." },
  { name: "Convertible", slug: "convertible", description: "Open-top cars for scenic drives and unforgettable getaways." },
  { name: "Sports Car", slug: "sports-car", description: "Fast, responsive cars built for an exciting driving experience." },
  { name: "Supercar", slug: "supercar", description: "Exotic high-performance cars for those who want to make a statement." },
  { name: "Compact SUV", slug: "compact-suv", description: "Small SUVs with a higher seating position and good fuel economy." },
  { name: "Mid-Size SUV", slug: "mid-size-suv", description: "Versatile SUVs with room for family, friends and luggage." },
  { name: "Full-Size SUV", slug: "full-size-suv", description: "Large SUVs with seating for big groups and plenty of cargo room." },
  { name: "Luxury SUV", slug: "luxury-suv", description: "Premium SUVs that combine space, power and first-class comfort." },
  { name: "Crossover", slug: "crossover", description: "Car-like handling with SUV practicality for all-round use." },
  { name: "Off-Road 4x4", slug: "off-road-4x4", description: "Rugged four-wheel-drive vehicles for rough terrain and remote routes." },
  { name: "Adventure & Safari", slug: "adventure-and-safari", description: "Tough, high-clearance vehicles equipped for long-distance exploration." },
  { name: "Pickup Truck", slug: "pickup-truck", description: "Powerful trucks for hauling, work projects and outdoor trips." },
  { name: "Minivan", slug: "minivan", description: "Family-friendly vans with sliding doors, comfort and flexible seating." },
  { name: "Passenger Van", slug: "passenger-van", description: "Spacious vans for group travel, tours and team transport." },
  { name: "Cargo Van", slug: "cargo-van", description: "Reliable vans for deliveries, moving and business logistics." },
  { name: "Family Cars", slug: "family-cars", description: "Safe, roomy vehicles designed for parents, kids and weekend trips." },
  { name: "Business Class", slug: "business-class", description: "Professional vehicles for meetings, client pickups and corporate travel." },
  { name: "Electric Vehicles", slug: "electric-vehicles", description: "Zero-emission cars with quiet, smooth driving and low running costs." },
  { name: "Hybrid", slug: "hybrid", description: "Fuel-saving cars that combine petrol and electric power for efficiency." },
  { name: "Chauffeur-Driven", slug: "chauffeur-driven", description: "Vehicles with a professional driver for stress-free, comfortable travel." },
  { name: "Airport Transfer", slug: "airport-transfer", description: "Dependable vehicles for punctual, hassle-free airport pickups and drop-offs." },
  { name: "Wedding & Events", slug: "wedding-and-events", description: "Elegant vehicles for weddings, galas and special occasions." },
];

async function seed() {
  console.log(`Seeding ${categories.length} categories...`);

  // onConflictDoNothing skips rows that already exist (e.g. your Mercedes 360
  // or a slug that is already used), so the script is safe to run twice.
  const inserted = await db
    .insert(vehicleCategories)
    .values(categories)
    .onConflictDoNothing()
    .returning({ id: vehicleCategories.id });

  console.log(`Inserted ${inserted.length} new categories.`);
  process.exit(0);
}

seed().catch((err) => {
  console.error("Seeding failed:", err);
  process.exit(1);
});
