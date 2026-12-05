# Product: Due This Week?

## Vision

One place where a class can see what is due this week. Students post what they see on Classroom, in a group chat or from a teacher, and everyone else reads it in one clean list.

## Target users

| User | What they need | What they must see first |
| --- | --- | --- |
| **Reader** (most students) | Know what is due, when, and for which subject | This week's list, soonest first |
| **Poster** (any student who spots an announcement) | Add an update in under a minute | A short form with only the required fields up front |
| **Guest** (examiner, new student, curious visitor) | Understand the app without an account | A demo planner with sample data |

Team: Maha Naveed (UI design and screen layouts), Alaiha Khan (project lead, Firebase setup and update data), Iqra Afridi (documentation, testing, final report).

## Full feature list

**Version 1**
- Welcome screen with "Get started" and "Continue as guest"
- Sign up and sign in with email and password (Firebase Authentication)
- Class code entered at sign-up so only the intended class can read and write data
- Weekly planner grouped by day, with previous and next week, a "Today" shortcut and a day strip
- Filter by update type on the planner
- Subject view to browse updates by subject
- Add an update: title, subject, type, due date and time, optional details, optional source
- Update details: full text, deadline, who added it and when, source
- Edit and delete, for the owner only
- Loading, empty, validation and error states on every data screen
- Guest mode with built-in sample data and a sign-in prompt when a guest tries to change anything

**Only if version 1 is finished and tested**
- Mark an item complete on this device only
- Google sign-in, if the setup is practical

## Roles and permissions

There are two roles: guest and signed-in student. "Owner" is not a role. It simply means the signed-in student whose user ID matches the `addedByUid` field on that update.

- Guests: demo data only, read-only.
- Signed-in students: read the class's updates, add updates, edit and delete their own.

There is no admin role in version 1. If someone posts wrong information, the person who posted it can correct or delete it, and the source field helps classmates double-check.

## Main user flows

**First visit**
Welcome, then either "Continue as guest" (demo planner) or "Get started" (create account with name, email, password and class code), then the planner.

**Return visit**
Open the app, then the planner directly if already signed in.

**Add an update**
Planner, then the plus button, then fill in the form, then Save. The planner shows the new item without a manual refresh.

**Check what is due**
Planner, pick a week and day, scan the list, tap an item for details. Use the type chips or the Subjects tab to narrow it down.

**Fix a mistake**
Open your own update, choose Edit, change it, Save. Or choose Delete and confirm.

**Guest tries to add**
A sheet explains that sign-in is needed and offers "Sign in" or "Not now".

## Data (summary)

Full details are in `tech-stack.md`.

- `classes`: class name, join code and the subject list.
- `users`: each student's name and class.
- `updates`: title, subject, type, dueDate, details, source, addedByUid, addedByName, classId, createdAt.

## Future ideas (not planned for this semester)

- Reminders and push notifications
- Class representative role
- A "Not sure" flag when an update is unverified
- Google Classroom import
- Several classes per account

## Risks and limits

| Risk or limit | How we handle it |
| --- | --- |
| Updates are typed by hand, so they can be wrong | Show who added it and when, plus an optional source note; the owner can edit or delete |
| Nothing checks that an update matches a real teacher announcement | State this clearly in the report and in the app's about text |
| Anyone with the class code can join | Keep the code private to the class; changing it is a manual step in the Firebase console |
| Wrong Firestore rules could expose data | Write the rules early and test them in the Firebase emulator before connecting real users |
| Three students, about three weeks | Keep to the 6 screens and 5 core features; no extras without approval |
| Firebase features might not work as expected | Do not claim a feature works until it has been connected and tested |
