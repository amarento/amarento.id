DO $$ BEGIN
 CREATE TYPE "public"."accommodation_status" AS ENUM('PENDING', 'ACCEPTED', 'DECLINED', 'REFUND_REQUESTED');
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 CREATE TYPE "public"."guest_type" AS ENUM('FRIEND', 'FAMILY');
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
ALTER TYPE "rsvp_status" ADD VALUE 'PENDING';--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "accommodation_bookings" (
	"id" serial PRIMARY KEY NOT NULL,
	"event_to_guest_id" integer NOT NULL,
	"accommodation_id" integer NOT NULL,
	"status" "accommodation_status" DEFAULT 'PENDING' NOT NULL,
	"nights" integer,
	"check_in_date" date,
	"check_out_date" date,
	"special_requests" text,
	"created_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
	"updated_at" timestamp with time zone
);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "accommodations" (
	"id" serial PRIMARY KEY NOT NULL,
	"client_id" integer NOT NULL,
	"name" varchar(256) NOT NULL,
	"provider" varchar(256) NOT NULL,
	"supports_refund" boolean DEFAULT false NOT NULL,
	"address" text,
	"google_maps_url" varchar(512) NOT NULL,
	"check_in_time" time DEFAULT '14:00:00' NOT NULL,
	"check_out_time" time DEFAULT '12:00:00' NOT NULL,
	"description" text,
	"is_active" boolean DEFAULT true NOT NULL,
	"created_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
	"updated_at" timestamp with time zone
);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "flows" (
	"id" serial PRIMARY KEY NOT NULL,
	"name" varchar(256) NOT NULL,
	"definition" json NOT NULL,
	"client_id" integer NOT NULL,
	"created_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
	"updated_at" timestamp with time zone
);
--> statement-breakpoint
CREATE TABLE IF NOT EXISTS "guest_flow_states" (
	"id" serial PRIMARY KEY NOT NULL,
	"guest_id" integer NOT NULL,
	"flow_id" integer NOT NULL,
	"current_node_id" varchar(256) NOT NULL,
	"data" json DEFAULT '{}'::json,
	"is_active" boolean DEFAULT true NOT NULL,
	"started_at" timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
	"updated_at" timestamp with time zone
);
--> statement-breakpoint
ALTER TABLE "events" ADD COLUMN "google_maps_url" varchar(512);--> statement-breakpoint
ALTER TABLE "events_to_guests" ADD COLUMN "guest_type" "guest_type";--> statement-breakpoint
ALTER TABLE "events_to_guests" ADD COLUMN "provided_accommodation_id" integer;--> statement-breakpoint
ALTER TABLE "guests" ADD COLUMN "bank_details" text;--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "accommodation_bookings" ADD CONSTRAINT "accommodation_bookings_event_to_guest_id_events_to_guests_id_fk" FOREIGN KEY ("event_to_guest_id") REFERENCES "public"."events_to_guests"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "accommodation_bookings" ADD CONSTRAINT "accommodation_bookings_accommodation_id_accommodations_id_fk" FOREIGN KEY ("accommodation_id") REFERENCES "public"."accommodations"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "accommodations" ADD CONSTRAINT "accommodations_client_id_clients_id_fk" FOREIGN KEY ("client_id") REFERENCES "public"."clients"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "flows" ADD CONSTRAINT "flows_client_id_clients_id_fk" FOREIGN KEY ("client_id") REFERENCES "public"."clients"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "guest_flow_states" ADD CONSTRAINT "guest_flow_states_guest_id_guests_id_fk" FOREIGN KEY ("guest_id") REFERENCES "public"."guests"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "guest_flow_states" ADD CONSTRAINT "guest_flow_states_flow_id_flows_id_fk" FOREIGN KEY ("flow_id") REFERENCES "public"."flows"("id") ON DELETE cascade ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
--> statement-breakpoint
DO $$ BEGIN
 ALTER TABLE "events_to_guests" ADD CONSTRAINT "events_to_guests_provided_accommodation_id_accommodations_id_fk" FOREIGN KEY ("provided_accommodation_id") REFERENCES "public"."accommodations"("id") ON DELETE set null ON UPDATE no action;
EXCEPTION
 WHEN duplicate_object THEN null;
END $$;
