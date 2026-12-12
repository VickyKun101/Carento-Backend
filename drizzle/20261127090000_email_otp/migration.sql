-- Preserve access for accounts created before mandatory email verification.
UPDATE "users" SET "email_verified_at" = "created_at" WHERE "email_verified_at" IS NULL;--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "pending_registrations" (
  "id" uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  "email" varchar(255) NOT NULL UNIQUE,
  "name" varchar(100) NOT NULL,
  "phone" varchar(32),
  "password_hash" text NOT NULL,
  "otp_hash" text NOT NULL,
  "expires_at" timestamptz NOT NULL,
  "last_sent_at" timestamptz NOT NULL DEFAULT now(),
  "attempts" integer NOT NULL DEFAULT 0,
  "created_at" timestamptz NOT NULL DEFAULT now()
);--> statement-breakpoint
CREATE INDEX IF NOT EXISTS "pending_registrations_expiry_idx" ON "pending_registrations" ("expires_at");
