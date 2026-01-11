ALTER TABLE "events" ADD COLUMN "rsvp_send_date" timestamp with time zone;--> statement-breakpoint
ALTER TABLE "events" ADD COLUMN "rsvp_deadline" timestamp with time zone;--> statement-breakpoint
ALTER TABLE "events" ADD COLUMN "follow_up_date" timestamp with time zone;--> statement-breakpoint
ALTER TABLE "events" ADD COLUMN "notes" text;