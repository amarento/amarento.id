ALTER TYPE "event_category" ADD VALUE 'engagement';--> statement-breakpoint
ALTER TABLE "events" DROP CONSTRAINT "events_related_event_id_events_id_fk";
