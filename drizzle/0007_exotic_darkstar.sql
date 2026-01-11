CREATE TABLE IF NOT EXISTS "tasks" (
	"id" serial PRIMARY KEY NOT NULL,
	"event_id" integer NOT NULL,
	"title" varchar(256) NOT NULL,
	"due_date" timestamp with time zone NOT NULL,
	"is_done" boolean DEFAULT false NOT NULL,
	"created_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
	"updated_at" timestamp with time zone
);
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "tasks" ADD CONSTRAINT "tasks_event_id_events_id_fk" FOREIGN KEY ("event_id") REFERENCES "public"."events"("id") ON DELETE no action ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
ALTER TABLE "events" DROP COLUMN IF EXISTS "rsvp_message_sent_at";--> statement-breakpoint
ALTER TABLE "events" DROP COLUMN IF EXISTS "rsvp_send_date";--> statement-breakpoint
ALTER TABLE "events" DROP COLUMN IF EXISTS "rsvp_deadline";--> statement-breakpoint
ALTER TABLE "events" DROP COLUMN IF EXISTS "follow_up_date";--> statement-breakpoint
ALTER TABLE "events" DROP COLUMN IF EXISTS "reminder_date";