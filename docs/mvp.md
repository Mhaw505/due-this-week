# MVP: Due This Week?

> A shared weekly academic planner for one class or section.
> Semester project, Mobile App Development, UET Peshawar.

## The idea in one sentence

For students in one class or section who miss deadlines because quizzes, assignments and notices are scattered across Classroom pages and group chats, **Due This Week?** is a mobile app that puts every update in one shared weekly planner. Unlike a chat group, each update has a subject, type and due date, so it can be filtered and found later.

## The one problem

Class updates live in many places. Dates and instructions get lost, deadlines are missed, and classmates keep asking each other what is due.

## Core features (version 1)

1. **Sign in or create an account.** Email and password with Firebase Authentication. A new student enters a class code to join the class.
2. **Weekly planner.** Updates for the selected week, in date order, with previous and next week navigation.
3. **Add an update.** Required: title, subject, type, due date and time. Optional: details and source.
4. **Update details, edit and delete.** Anyone in the class can read the full details. Only the student who added an update can edit or delete it.
5. **Filter.** Filter by update type on the planner, and browse by subject on the Subjects screen.

Every screen that loads data also handles loading, empty, validation and error states.

**Only after 1 to 5 are finished and tested:** a student can mark an item complete. This is saved on their own device only and is not shared.

## Not in version 1

- Automatic Google Classroom sync
- Discussion forums or comments
- File uploads
- Push notifications
- Class representative or admin roles
- Verifying that an update matches a real teacher announcement (the optional source field helps classmates check)

## Minimum screens (6)

1. Welcome
2. Sign in / create account
3. Weekly planner
4. Add or edit an update (one form, two modes)
5. Update details
6. Subject view

## Who can do what

| Action | Guest | Signed-in student | Student who added the update |
| --- | --- | --- | --- |
| Browse demo data | Yes | Yes | Yes |
| See the class's real updates | No | Yes | Yes |
| Add an update | No | Yes | Yes |
| Edit or delete an update | No | No | Yes |

Guests only see built-in sample data on the device. They never read the class's real Firestore data.

## Demo (3 minutes)

1. Open the app and continue as guest to show the planner with sample data.
2. Sign in as a student and show the class's weekly planner.
3. Add a new update on one phone and show it appearing on a second phone.
4. Open its details, edit it, then try to edit someone else's update to show it is blocked.
5. Filter by type and by subject.
6. Show an empty state and an error state (turn off the internet).

## Done means

- All 6 screens work on a real Android phone.
- Updates are shared between at least two accounts in real time.
- Only the owner can edit or delete an update, and this is enforced by Firestore rules that were tested.
- The README, the report and the demo script are written.
