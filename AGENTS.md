# Project rules: Due This Week?

A shared weekly academic planner for one class. Flutter semester project, UET Peshawar.
Team: Maha Naveed (UI), Alaiha Khan (project lead, Firebase), Iqra Afridi (docs and testing).
The team are students. Explain things in simple steps and say which file to edit and where.

## Read first
- Read every file in `docs/` before you start a task: `mvp.md`, `product.md`, `tech-stack.md`, `design.md`, `plan.md`.
- The approved design is `design/index.html`. Follow it exactly. Do not invent screens or change the look.
- If two files contradict each other, stop and ask me.

## Scope
- Six screens only: Welcome, Sign in / Create account, Weekly planner, Add or edit update, Update details, Subjects.
- Not in this version: Google Classroom sync, forums, file uploads, push notifications, admin roles.
- Do not add features, screens or packages without asking me first and explaining why.

## Stack
- Flutter (stable) and Dart with null safety.
- State management: Riverpod. Navigation: `go_router`. Font: Poppins through `google_fonts`.
- Backend: Firebase Authentication and Cloud Firestore. Follow `docs/tech-stack.md`. Do not switch libraries.

## Structure
- Feature-based clean architecture: `lib/core` and `lib/features/<feature>/{data,domain,presentation}`.
- Features: `auth`, `updates`, `guest`.
- Presentation talks to domain, domain talks to data. Screens never call Firebase directly.
- Keep widgets small and reusable. Move a widget to its own file when it grows past about 80 lines.

## Code style
- No hardcoded colors, font sizes or texts. Use the theme and constants built from `docs/design.md`.
- Use `const` constructors wherever possible.
- Never use `print`. Use the project logger.
- Every screen that loads data handles loading, empty and error states.
- Every form shows clear validation messages under the field.
- Dates: store one real `DateTime` / Firestore `Timestamp` called `dueDate`. Work out day names, labels and the week in code with `intl`. Never store or hardcode day names or week dates.
- Use clear names. No unexplained abbreviations.

## Firebase and security
- Use the **development** Firebase project only. Never touch real class data while building.
- Never put service account keys, passwords or admin credentials in code or in Git.
- Guests never read Firestore. Guest mode uses built-in sample data.
- Only the student who added an update (`addedByUid`) may edit or delete it. Never change this rule.
- Show me every Firestore rules change and every database change before you apply it. Do not delete data without asking me.
- Do not say a Firebase feature works until it has been connected and tested. Say what you tested and what the real result was.

## How to work
- Work on one phase of `docs/plan.md` at a time. Do not start the next phase.
- Before you write code, tell me your plan in 3 to 5 lines.
- After you finish, list every file you created, changed or deleted, and tell me how to run it.
- Do not change files outside the task.
- Run `flutter analyze` and `flutter test` before you say a task is done. Report the real result. Never say tests pass if you did not run them.
- If you are not sure about an API, check the docs. Do not guess.

## Commands
- Run: `flutter run`
- Analyze: `flutter analyze`
- Test: `flutter test`
- Format: `dart format .`
