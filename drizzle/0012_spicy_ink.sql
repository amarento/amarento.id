DO $$ BEGIN
 CREATE TYPE "public"."angpao_type" AS ENUM('digital', 'physical');
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
ALTER TYPE "rsvp_status" ADD VALUE 'ANSWERING';--> statement-breakpoint
ALTER TABLE "angpaos" ADD COLUMN "type" "angpao_type" DEFAULT 'physical' NOT NULL;