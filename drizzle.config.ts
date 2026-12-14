
import { defineConfig } from "drizzle-kit";
import "dotenv/config";

declare const process: { env: { DATABASE_URL: string } };

export default defineConfig({
   schema: "./src/db/schema/index.ts",
   out: "./drizzle",
   dialect: "postgresql",
   schemaFilter: ["public"],
   dbCredentials: {
      url: process.env.DATABASE_URL!,
   },
});