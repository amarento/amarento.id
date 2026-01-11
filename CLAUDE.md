# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Amarento.id is a WhatsApp RSVP management platform for events, built with Next.js 15, TypeScript, and a comprehensive tech stack. It provides an event-centric workflow for managing complex events with multiple sub-events, guest management, WhatsApp messaging integration, and administrative dashboards.

## Development Commands

### Core Development

- `npm run dev` - Start development server on port 3001
- `npm run build` - Build the application for production
- `npm start` - Start production server on port 3001

### Database Operations (Drizzle ORM + PostgreSQL)

- `npm run db:generate` - Generate database migrations from schema changes
- `npm run db:migrate` - Apply database migrations to the database
- `npm run db:push` - Push schema changes directly to database (development)
- `npm run db:studio` - Open Drizzle Studio for database management
- `npm run db:seed` - Seed the database with initial data
- `npm run db:dump` - Create database backup to backups/backup.sql

### Code Quality

- `npm run lint` - Run Biome linter (via ultracite)
- `npm run format` - Format code with Biome (via ultracite)

The project uses Ultracite (v5.0.26) for unified code formatting and linting with Biome configuration.

## Architecture Overview

### Data Model (Event-Centric)

The application follows an event-centric workflow where:

- **Clients** have multiple **Events** (ceremonies, receptions, parties)
- **Events** can be related to each other (e.g., Holy Matrimony → Reception)
- **Guests** are associated with specific events through `events_to_guests` junction table
- Each guest can have different RSVP status per event
- **RSVP Messages** are tracked per event with delivery status
- **Angpao tracking** system for gift management
- **Flow Editor** for custom guest communication workflows

### Key Database Tables

- `clients` - Client information and contact details
- `events` - Event details with categories, locations, and scheduling
- `guests` - Guest contact information and names
- `events_to_guests` - Junction table for guest-event relationships with RSVP status
- `rsvp_messages` - WhatsApp message tracking with delivery status
- `angpaos` - Gift tracking system with recipient and type information
- `flows` - Custom communication flow definitions
- `guest_flow_states` - Flow execution state per guest

### Application Structure

#### Route Structure

- `/` - Public marketing pages
- `/dashboard` - Protected admin dashboard
- `/dashboard/clients` - Client management with event overview
- `/dashboard/clients/[id]` - Individual client dashboard with event cards
- `/dashboard/clients/[id]/events` - Event management and guest lists
- `/dashboard/events` - Global event overview
- `/dashboard/flows` - Communication flow editor
- `/dashboard/messages` - Message template management

#### Component Architecture

- `~/components/ui/` - Shadcn/ui components (Radix UI + Tailwind)
- `~/components/data-table/` - Reusable data table components with TanStack Table
- `~/components/flow-editor/` - React Flow-based workflow editor
- `~/server/db/` - Drizzle ORM schema and database configuration
- `~/hooks/` - Custom React hooks for state management

### Key Technologies

- **Frontend**: Next.js 15 App Router, React 19, TypeScript
- **Styling**: Tailwind CSS 4.1, Radix UI components, Framer Motion
- **Database**: PostgreSQL with Drizzle ORM
- **Authentication**: NextAuth.js v4
- **Forms**: React Hook Form + Zod validation
- **State Management**: Zustand, TanStack Query
- **WhatsApp Integration**: Meta Graph API via custom contracts
- **Flow Editor**: React Flow (@xyflow/react)
- **Charts**: Recharts for dashboard analytics

### Environment Configuration

The project uses `@t3-oss/env-nextjs` for type-safe environment variables:

- `DATABASE_URL` - PostgreSQL connection string
- `BUSINESS_ACCOUNT_ID` & `GRAPH_API_TOKEN` - Meta WhatsApp Business API
- `APP_ID` - Meta App ID for webhook verification

### Development Patterns

- Server Actions with `zsa` (Zod Server Actions) for type-safe API endpoints
- Component co-location pattern (components alongside their pages)
- Custom hooks for reusable business logic
- Event-driven architecture for RSVP status updates
- Real-time RSVP status tracking through WhatsApp webhooks

### Testing

No formal test framework is configured - the project relies on TypeScript compilation and runtime validation via Zod schemas.

### External Integrations

- WhatsApp Business API for RSVP messaging
- Supabase PostgreSQL database (can be inferred from dump command)
- Vercel Analytics for usage tracking
- Custom printer backend (Python) for receipt generation

### Special Features

- Multi-event support with related event linking
- Guest flow automation with visual flow editor
- Angpao (gift envelope) tracking system with digital/physical types
- WhatsApp message delivery status tracking
- QR code generation for check-ins
- Excel export functionality for guest lists
- Real-time dashboard with event analytics

## Important Notes

- Port 3001 is used for both development and production
- Database migrations should be generated before pushing schema changes
- The codebase has specific Indonesian wedding terminology (angpao, etc.)
- Event codes are unique identifiers used for WhatsApp RSVP integration
- The project includes a separate Python backend for thermal printing

## UI rules

Usage rule:
When asked to create or write ui components, please use shadcn components. Always use the MCP server of shadcn-ui.

Planning rule:
when asked to plan using anything related to shadcn

- always use the mcp server during planning
- apply components wherever components are applicable
- use whole blocks where possible (e.g. login page, calender) instead of component

Implementation rule

- First, call the demo tool to see how it is being used
- Then, implement it so that it is implemented correctly according to the demo component
