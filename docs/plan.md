# Plan: Due This Week?

Work on **one phase at a time**. Finish, run and review a phase before starting the next. Nothing is marked as working until it has been run and tested.

Roles: **Maha** (UI and screen layouts), **Alaiha** (project lead, Firebase and update data), **Iqra** (documentation, testing, final report). Everyone reviews the AI's code before it is committed.

## Phase 0: Setup (before week 12)

Done means:
- [ ] `flutter doctor` shows no errors
- [ ] One AI coding agent installed and working
- [ ] `AGENTS.md` added (and `CLAUDE.md` with `@AGENTS.md` if using Claude Code)
- [ ] Skills installed: `flutter-clean-arch` and the official Flutter skills
- [ ] Dart and Flutter MCP server connected
- [ ] `docs/` contains the five plan files
- [ ] Git started, first commit made, all three teammates can push
- [ ] A **development** Firebase project created (never real class data while building)

## Phase 1: Design (week 12)

Owner: Maha, with review from the whole team.

- [ ] Review all five plan files for contradictions and missing screens
- [ ] Build `design/index.html` with the 6 screens (plus splash and the guest sheet) at 360 x 800, following `design.md`
- [ ] Show all states: loading, empty, error, validation
- [ ] Check at 360 x 800 and 412 x 915
- [ ] Team **approves** the design. No approval, no app code.

Done means: the team can click through the whole flow in a browser and nobody has changes left.

## Phase 2: Development (weeks 13 and 14)

### Frontend (week 13), dummy data only

Each sub-phase: build from the approved design, run `flutter analyze`, run the app, review, then commit.

**2.1 Foundation, splash, welcome and sign-in (3 screens)**
- [ ] Theme (colors, Poppins, shapes), router, folder structure
- [ ] Splash, Welcome, Sign in / Create account (UI only, no Firebase yet)
- [ ] Guest path leads to the planner

Done means: you can move from Welcome to the planner as a guest, with no overflow errors.

**2.2 Planner, details and subjects (3 screens)**
- [ ] App shell with bottom navigation (rail on larger screens)
- [ ] Planner: week navigation, day strip, type chips, list grouped by day, sorted by `dueDate`
- [ ] Update details
- [ ] Subjects screen
- [ ] Loading, empty and error states, with dummy data that can trigger each one
- [ ] Guest banner with sample data

Done means: dates come from a real `DateTime` (no hardcoded week), filters work, and every state can be shown.

**2.3 Add and edit form (1 screen, two modes)**
- [ ] All fields, pickers and validation messages
- [ ] Same form reused for edit
- [ ] Guest "sign in needed" sheet
- [ ] Delete confirmation with Undo

Done means: adding, editing and deleting work on the dummy data, and every validation rule in `design.md` is enforced.

### Backend (week 14), development Firebase project only

**2.4 Firebase setup, rules and data**
- [ ] `flutterfire configure`; Authentication (email and password) turned on
- [ ] One class document with join code and subject list
- [ ] Composite index on `classId` and `dueDate`
- [ ] Firestore security rules written as described in `tech-stack.md`
- [ ] Rules tested in the Firebase emulator: a student cannot read another class, cannot edit someone else's update, and cannot change `addedByUid`
- [ ] Optional: Google sign-in, only if everything above is done

Done means: the rules tests pass and the real results were read, not assumed.

### Integration (week 14)

**2.5 Connect the app to Firebase**
- [ ] Sign up (with class code), sign in, sign out
- [ ] Replace the dummy repository with the real Firestore one; keep the domain layer unchanged
- [ ] Live updates between two phones
- [ ] Owner-only edit and delete in the UI, matching the rules
- [ ] Loading, empty and error states with real data and with no internet
- [ ] Optional, only if everything above is tested: mark complete on this device

Done means: two accounts on two phones see each other's updates, and a non-owner cannot change an update.

## Phase 3: Testing and fixes (week 15)

Owner: Iqra, with the whole team fixing.

- [ ] Unit and widget tests written, run, and results read
- [ ] Rules tests re-run
- [ ] Real-phone test: main flows, no internet, empty states, small screens, slow network
- [ ] Strict code review: layers, names, error handling, secrets, unused code
- [ ] Fix the most important problems first
- [ ] Release build for Android prepared (app name, package ID, icon, permissions, signing)

Done means: a release build runs on a real phone and the test checklist has no blocking issues.

## Phase 4: Documentation and demo (week 15)

Owner: Iqra.

- [ ] `README.md`: what the app does, screenshots, how to run it, structure, tech stack
- [ ] Final report, including the scope, limits (manual entry, no verification of announcements) and what was tested
- [ ] 3-minute demo script, rehearsed
- [ ] Optional: a 30-second demo video

Finish with: a working app, the plan files, the approved design, a README and the final report.

## Start of every AI session

```text
Read AGENTS.md and every file in docs/.
Summarize the project in 5 lines. Tell me which phase of plan.md we are on.
Then wait for my task.
```
