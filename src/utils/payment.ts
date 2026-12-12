// The ONE place where payment happens. Right now it is a fake/test payment
// that always succeeds. Later, replace the body with Paystack/Stripe/etc.
import { randomBytes } from "node:crypto";

export type PaymentTarget =
   | { kind: "sale"; salesOrderId: string }
   | { kind: "rental"; rentalBookingId: string };

export function generateNumber(prefix: string) {
   const d = new Date().toISOString().slice(0, 10).replace(/-/g, "");
   return `${prefix}-${d}-${randomBytes(3).toString("hex").toUpperCase()}`;
}

// Returns the values to insert into the `payments` table.
export function processPayment(args: {
   amount: string;
   currency: string;
   target: PaymentTarget;
}) {
   return {
      reference: generateNumber("PAY"),
      salesOrderId: args.target.kind === "sale" ? args.target.salesOrderId : null,
      rentalBookingId:
         args.target.kind === "rental" ? args.target.rentalBookingId : null,
      method: "card" as const,
      provider: "other" as const,
      status: "successful" as const,
      amount: args.amount,
      currency: args.currency,
      paidAt: new Date(),
      metadata: { test: true },
   };
}
