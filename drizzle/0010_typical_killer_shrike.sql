DO $$ BEGIN
 CREATE TYPE "public"."message_status" AS ENUM('SENT', 'DELIVERED', 'READ', 'FAILED');
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 CREATE TYPE "public"."message_type" AS ENUM('initial', 'reminder', 'follow_up', 'notification');
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "rsvp_messages" (
	"id" serial PRIMARY KEY NOT NULL,
	"event_to_guest_id" integer NOT NULL,
	"message_type" "message_type" DEFAULT 'initial' NOT NULL,
	"sent_at" timestamp with time zone NOT NULL,
	"wamid" varchar(256) NOT NULL,
	"message_status" "message_status" DEFAULT 'SENT' NOT NULL,
	"delivered_at" timestamp with time zone,
	"read_at" timestamp with time zone,
	"failure_reason" text,
	"created_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
	"updated_at" timestamp with time zone
);
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "rsvp_messages" ADD CONSTRAINT "rsvp_messages_event_to_guest_id_events_to_guests_id_fk" FOREIGN KEY ("event_to_guest_id") REFERENCES "public"."events_to_guests"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
