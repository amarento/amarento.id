DO $$ BEGIN
 CREATE TYPE "public"."event_type" AS ENUM('personal', 'organization');
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
ALTER TABLE "events" ADD COLUMN "event_type" "event_type" DEFAULT 'personal' NOT NULL;