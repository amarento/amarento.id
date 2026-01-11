# Event-Centric Workflow Documentation

## Overview

The Amarento.id application has been updated to support an **event-centric workflow** that allows for better management of complex events with multiple sub-events and different guest lists.

## Key Changes

### Data Model Updates

1. **New Event Fields:**
   - `eventCategory`: Categorizes events (ceremony, holy_matrimony, reception, party, meeting, conference, other)
   - `relatedEventId`: Links related events together (e.g., Holy Matrimony → Reception)
   - `rsvpMessageSentAt`: Tracks when RSVP messages were sent for each event

2. **Guest Relationships:**
   - Guests are now associated with **events** through the `events_to_guests` junction table
   - Each guest can be invited to multiple events with different RSVP statuses
   - Removed direct client-to-guest relationships

### Workflow

#### For Event Organizers:

1. **Create Client**: Add client information (name, contact details)
2. **Create Events**: 
   - Add individual events (e.g., "Holy Matrimony", "Reception")
   - Link related events using `relatedEventId`
   - Set event category for proper RSVP message handling
3. **Manage Guests per Event**:
   - Add guests to specific events
   - Each event has its own guest list
   - Guests can be invited to one or multiple events
4. **Send RSVP Messages**:
   - Each event gets its own unique `event_code`
   - RSVP server can generate different messages based on `eventCategory`
   - Track message sending with `rsvpMessageSentAt` timestamp

#### Example: Wedding with Two Events

```
Client: "John & Jane Wedding"
├── Event 1: "Holy Matrimony"
│   ├── Category: holy_matrimony
│   ├── Guest List: Close family (50 people)
│   └── RSVP Message: "Join us for the Holy Matrimony ceremony..."
└── Event 2: "Reception"
    ├── Category: reception
    ├── Related Event: Event 1
    ├── Guest List: Extended family & friends (200 people)
    └── RSVP Message: "Celebrate with us at the reception..."
```

### Pages and Components

1. **Client Dashboard** (`/dashboard/clients/[id]`):
   - **Main Content Area:**
     - Search functionality for events
     - Events grouped by month for better overview
     - Visual event cards with date blocks
     - Event status indicators (Draft/RSVP Sent)
   - **Right Sidebar:**
     - Calendar component for date navigation
     - Upcoming tasks and reminders
     - Task priority indicators (High/Medium/Low)

2. **Event Management** (`/dashboard/clients/[id]/events`):
   - Create and manage events
   - View event details and related events
   - Manage guest lists per event
   - Send RSVP messages per event

3. **Event Cards**:
   - Display event information with visual date blocks
   - Show guest lists with collapsible interface
   - Track RSVP status per event
   - Quick actions for event management

4. **Scheduling and Reminders System:**
   - RSVP send date tracking
   - RSVP deadline monitoring
   - Follow-up date reminders
   - Event notes for additional context

### API Changes

#### New Actions:

- `addEvent`: Create new events with categories and relationships
- `updateEvent`: Modify event details
- `deleteEvent`: Remove events and associated guest relationships
- `addGuestToEvent`: Add guests to specific events
- `removeGuestFromEvent`: Remove guests from events
- `markRsvpMessageSent`: Track RSVP message sending

#### Updated Actions:

- `getEventsByClient`: Fetch all events for a client with guest relationships
- `getClients`: Include event count and relationships

### Benefits

1. **Flexible Event Structure**: Support for any number of related events
2. **Targeted RSVP Messages**: Different messages for different event types
3. **Better Guest Management**: Guests can be invited to specific events only
4. **Clear Workflow**: Separate event and guest management interfaces
5. **Scalable**: Works for both simple single events and complex multi-event scenarios

### Migration from Legacy System

Existing data with direct client-guest relationships should be migrated to:
1. Create a default event for each client
2. Move guests to the event through `events_to_guests`
3. Update UI to use the new event-centric workflow

### RSVP Server Integration

The external RSVP server can differentiate events by:
- `event_code`: Unique identifier per event
- `eventCategory`: For message template selection
- Event-specific guest lists through the API

This allows the RSVP system to send appropriate messages based on the event type and guest list.
