DO $$ BEGIN
 CREATE TYPE "public"."event_category" AS ENUM('ceremony', 'holy_matrimony', 'reception', 'party', 'meeting', 'conference', 'other');
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
ALTER TABLE "events" ADD COLUMN "event_category" "event_category" DEFAULT 'ceremony' NOT NULL;--> statement-breakpoint
ALTER TABLE "events" ADD COLUMN "related_event_id" integer;--> statement-breakpoint
ALTER TABLE "events" ADD COLUMN "rsvp_message_sent_at" timestamp with time zone;--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "events" ADD CONSTRAINT "events_related_event_id_events_id_fk" FOREIGN KEY ("related_event_id") REFERENCES "public"."events"("id") ON DELETE no action ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
