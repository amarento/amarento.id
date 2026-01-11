# TO DO

## 07.09.2025

[x] feat: optimize rsvp refetch
[x] feat: unify loading spinner
[x] feat: edit guest dialog should update the booking reference
[x] feat: the dialog should allow user to input the number of the nights and the date
[ ] feat: add guest table number
[ ] feat: enable toggle sidebar
[ ] feat: make design to be responsive
[ ] fix: import guest does not work for more than 100 entries.
[ ] feat: update fetch events when tasks is updated
[ ] feat: export with options to export filtered data.
[ ] feat: nuqs for events dashboard.
[ ] feat: automatically check if a user with the phone number already exists when adding guest.
[ ] feat: add multi-step and selection to select the accomodation or create a new one
[ ] feat: when creating it should check if the accomodation with the same name already exists.
[ ] feat: add check column to select multiple rows
[ ] feat: update database structure for rsvp server
client <> rsvp server and not events-to-guest table
[ ] feat: update database schema for flow message in table. Keep message history for data processing.
[ ] feat: redesign accommodation overview and menu selection overview

## 20.08.2025

[x] feat: add progress bar for rsvp mode
[x] fix: tooltip arrow left does not work
[x] feat: add accommodation overview
[x] feat: add name list column
[x] feat: update guest dialog to update guest names, accommodation status and bank details
[x] feat: update event dashboard to add menu selection overview.
[x] feat: add new column to display menu selection.
[x] feat: update tooltip style
[x] feat: sticky column for table
[x] action column
[x] name and phone column

## 14.08.2025

[x] feat: move add guest dialog from dialog to a page
[x] feat: test if the new add guest works
[x] fix: sidebar menu button cursor pointer

## 09.08.2025

[x] feat: extend event dashboard with angpao information.
[x] feat: show guest as list instead of cards.
[x] fix: server information check not updating.
[x] feat: actions column is missing in the guest list dashboard
[x] feat: default view mode based on date.

- rsvp if < rsvp deadline
- monitoring if > rsvp deadline
- check in > event date
  [x] feat: update rsvp status answering with new type
- {status: "answering" | "initial" | "completed", flow: "name of the flow" }
  [x] feat: update rsvp status pending colour to yellow and icon to hour
  [x] feat: enable read from excel file when adding event.
  [x] feat: update logic when reading excel data
  [x] move start column for guest list
  [x] add logic to automatically set guest type
  [x] add logic to add new accomodation with the details
  [x] add logic to automatically set accomodation id
  [x] feat: add new column for accomodation
  [x] feat: add new column for guest type
  [x] feat: improve accomodation column ui
  [x] feat: handle refund requested status
  [x] fix: handle angpao data
  [x] feat: add new actions to copy bank details refund information
  [x] fix: select events ui when adding guest
  [x] fix: add guest type and accommodation information
  in add guest and edit guest dialog.
  [x] fix: enable filter by accommodation.
  [x] fix: kpi pending information
  [x] feat: early duplicate detection in excel guest list import

## 28.07.2025

[x] feat: add new action to export dashboard as excel
[x] feat: add vercel analytics
[x] feat: add template message manager
[ ] feat: enable to display whatsapp message template
[ ] feat: add message flow editor
[ ] feat: add authentication
[ ] feat: add analytics for the events
[ ] feat: add guests page. enable to see which events they belong to

[ ] feat: update clients page design
[ ] feat: migrate to next-safe-action
[ ] feat: update homepage dashboard
[ ] fix: secondary color for dark mode

## 17.07.2025

[x] feat: query invalidation/revalidate cache for clients page
[x] feat: update add-guest-dialog to select which events the guest should be added to
[x] feat: add rsvp message status
[x] feat: show loading spinner/animation while answering
[x] feat: add user rsvp state
[x] feat: update complex filtering and pagination
sorting, filtering, columns shown, pagination
https://tablecn.com/
https://www.kibo-ui.com/
[x] feat: add new last responded status column and filter functionality
[x] feat: enable filter based on answering status

## 16.07.2025

[x] fix: automatically switch event id when adding guest.
[x] feat: enable user to have a selection to send with QR or without QR when sending the reminder.
[x] feat: implement automatic rsvp server check
[x] feat: revalidate rsvp server state after update
[x] fix: multilpe countdown decrement
[x] feat: add new action button on guest list to allow copy of the id
[x] fix: revalidate path when client id is not passed
[x] feat: add new rsvp messages table to handle message state

## 15.07.2025

[x] fix: fix add guest to invalidate query.
[x] fix: fix delete guest to invalidate query.
[x] feat: enable sent initial for individual guest.
[x] feat: enable user to update rsvp wa count.
[x] feat: automatically pre-filled rsvp wa count based on selected status

## 06.07.2025

[x] Enable add guests by loading the excel file
[x] Add action buttons to delete or edit event
[x] Fix upcoming tasks status
[x] Fix send rsvp and send reminder actions
[x] Enable the send rsvp and send reminder action button
only if the status is online/healthy
[x] Add indication for send actions based on server status and task status.
[x] Add tooltip message based on server status and task status.
[x] Enable user to upload image and preview image
[x] Think how to separate the clients
[x] Think how to handle the guests separation

# style

[x] Fix types in actions of the events

## [05.08.2024] 👨‍💻 Initial project

- [x] Create guests rsvp schema
- [x] Create clients rsvp schema
- [x] Refactor components and fix errors
- [ ] Clients dashboard
  - [x] Update client schema with client code
  - [x] Generate client code when adding client to database
  - [x] Create client management table
  - [x] Add button to read client from excel
  - [x] Add client directly from excel
  - [x] Add button to delete client
  - [x] Add button to redirect to clients page
  - [ ] Fix send initial message action

## [28.10.2024] 👨‍💻 Create application dashboard

- [x] Add application dashboard
  - [x] Add navigations
- [ ] Client dashboard
  - [x] Redesign actions column.
  - [x] Add client table
  - [x] Add client directly from excel
  - [x] Add button to delete client
  - [ ] Enable to add client manually
  - [ ] Check client actions

- [ ] Guests dashboard
  - [x] Redesign guest dashboard page.
  - [x] Update KPI
  - [x] Update action columns.
  - [x] Show guest info in the dashboard.
  - [ ] Dynamically update breadcrumbs.
  - [ ] handle success and error actions.

- [ ] perkiaachen
  - [x] registration form
    - [x] Add days countdown.
    - [x] Add logic for max. guests.
    - [x] Add information for gift exchange. No food and drinks.
    - [x] Update address to be optional.
    - [x] Create new database and relationships.
    - [x] Add dashboard to manage people.
    - [x] Add attend column to guest dashboard.
  - [x] whatsapp bot
    - [x] Add logic to update rsvp after replying.
    - [x] Max. RSVP 1 week sebelum acara.
    - [x] Add logic to send individual initial message.

  - [ ] scanner
    - [x] Add welcome page.
    - [x] Add scanner page
    - [x] Add check in page and check in logic.
    - [ ] Add bluetooth and print sticker logic.
    - [x] Add attend confirmation page.
    - [x] Add gift exchange dashboard.
    - [x] Implement local storage to save results.
    - [x] Add authentication for scanner welcome page.

## [21.11.2024] 👨‍💻

- [x] dashboard
  - [x] create button to download template file
