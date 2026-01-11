DO $$ BEGIN
 CREATE TYPE "public"."angpao_recipient" AS ENUM('bride', 'groom', 'both');
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "angpaos" (
	"id" serial PRIMARY KEY NOT NULL,
	"bringer_guest_id" integer NOT NULL,
	"from_guest_id" integer NOT NULL,
	"event_id" integer NOT NULL,
	"recipient" "angpao_recipient" DEFAULT 'both' NOT NULL,
	"is_received" boolean DEFAULT false NOT NULL,
	"amount" varchar(100),
	"notes" text,
	"created_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
	"updated_at" timestamp with time zone
);
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "angpaos" ADD CONSTRAINT "angpaos_bringer_guest_id_guests_id_fk" FOREIGN KEY ("bringer_guest_id") REFERENCES "public"."guests"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "angpaos" ADD CONSTRAINT "angpaos_from_guest_id_guests_id_fk" FOREIGN KEY ("from_guest_id") REFERENCES "public"."guests"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "angpaos" ADD CONSTRAINT "angpaos_event_id_events_id_fk" FOREIGN KEY ("event_id") REFERENCES "public"."events"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
ALTER TABLE "events_to_guests" DROP COLUMN IF EXISTS "angpao";--> statement-breakpoint
ALTER TABLE "events_to_guests" DROP COLUMN IF EXISTS "entrusted_gift_from";