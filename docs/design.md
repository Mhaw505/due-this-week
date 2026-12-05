# Design: Due This Week?

The look should feel like a polished everyday app (Google Classroom, LinkedIn, Instagram): calm, focused, one job per screen. The earlier HTML prototype is a reference for colors and the mascot only. Its structure is replaced.

## Principles

1. **One screen, one purpose, one main action.**
2. **No developer navigation.** No "01 Welcome, 02 Login…" tabs, no screen switcher.
3. **Auth screens have no app bar or bottom bar.** They are full screen and focused.
4. **The app name appears only on the splash and Welcome screens.** Inside the app, each screen's title says what the screen is ("This week", "Subjects").
5. **The mascot is used sparingly:** splash, Welcome, and empty states. Not in headers, not on every screen.
6. **Soft, not boxed.** Light surfaces, thin dividers and gentle shadows. No heavy dark outlines.
7. **Real navigation:** screens push on top of each other with a back arrow; Add opens as a full-screen form.

## Brand

- **Mascot:** a friendly small alien (existing icon from the prototype).
- **Tagline:** "Your class deadlines, shared"
- **Font:** Poppins for everything (Regular 400, Medium 500, SemiBold 600).

### Colors

| Role | Hex |
| --- | --- |
| Background (warm cream) | `#F4F1EA` |
| Surface (cards, sheets) | `#FFFFFF` |
| Surface soft (chips, inputs) | `#FAF8F3` |
| Primary (deep forest green) | `#1E3211` |
| Primary hover or pressed | `#284217` |
| Secondary green | `#354E24` |
| Green tint (selected, highlights) | `#E5E9DF` |
| Text main | `#1E3211` |
| Text muted | `#5A6B4E` |
| Divider | `#E3DFD3` |
| Error | `#B3261E` |

### Update type colors (chip text, with a 12% tint of the same color as the chip background)

| Type | Hex |
| --- | --- |
| Quiz | `#B8741A` |
| Assignment | `#2E6B3F` |
| Presentation | `#3F6C8F` |
| Notice | `#7A6F5A` |

Type is always shown with a text label too, never color alone.

## Spacing, shape, type scale

- Spacing unit: 4. Use 8, 12, 16, 24, 32.
- Screen horizontal padding: 20 on phones.
- Radius: buttons 16 (fully rounded for the main button), cards 20, chips 999, bottom sheets 28 on top.
- Shadow: very light, only on floating items (the add button, sheets).
- Minimum tap target: 48 x 48.
- Type scale: screen title 24 SemiBold; section heading 16 SemiBold; body 14 Regular; small 12 Regular.

## Components

- **Primary button:** forest green fill, cream text, full width on forms, height 52.
- **Secondary button:** white fill, thin green outline.
- **Text field:** soft surface fill, 1 px divider border, green border on focus, label above, error text below in red.
- **Type chip:** small rounded label, tinted background.
- **Filter chip:** selected = green fill with cream text; unselected = soft surface with a thin border.
- **Update row (planner):** white card; left: title (SemiBold) and "Subject · 11:59 pm"; right: type chip. Optional completed check on the far right.
- **Day header:** "Today · Sat, 5 Dec" or "Wed, 9 Dec", sticky while scrolling.
- **Bottom navigation:** two tabs (Planner, Subjects) and a centered floating add button.
- **Bottom sheet:** used for the account menu, subject picker and the guest "sign in needed" message.
- **Toast (snackbar):** short messages such as "Update added". "Update deleted" has an Undo button.
- **Icons:** one outline icon style (Material Symbols rounded).

## Screen flow

```text
Splash -> Welcome -+-> Continue as guest ----------------------+
                   |                                           |
                   +-> Get started -> Sign in / Create account +-> App shell
                                                                   |
App shell (bottom bar: Planner | Subjects | + )                     |
  Planner  -> Update details -> Edit update (same form as Add)     |
  Subjects -> Planner filtered by that subject                     |
  +        -> Add update (full-screen form)                        |
```

## Screens

| # | Screen | Main action | Key contents |
| --- | --- | --- | --- |
| 1 | Welcome | Get started | Mascot, app name, tagline, "Get started" (primary), "Continue as guest" (text button). No bars. |
| 2 | Sign in / Create account | Sign in or Create account | Segmented switch between the two modes. Create account asks for name, email, password and class code. Sign in asks for email and password. "Forgot password" link. Optional Google button below a divider. Back arrow only. |
| 3 | Weekly planner | Open an update | Title "This week" with the date range, previous and next arrows and a "Today" chip. A 7-day strip (Mon to Sun) with a dot on days that have updates; tapping a day scrolls to that day. Type filter chips. A list grouped by day. Account avatar opens a small sheet (name, sign out). |
| 4 | Add or edit an update | Save | Full-screen form with a close button. Fields: Title\*, Subject\*, Type\* (chips), Due date\*, Due time\*, Details, Source (with quick suggestions: Google Classroom, WhatsApp group, Teacher in class, Notice board). Save button fixed at the bottom. |
| 5 | Update details | Back to the planner (read) or Edit (owner) | Type chip, title, subject, due date and time with a relative note such as "in 2 days", details, source, "Added by Name · date". Edit and Delete only if the user is the owner. Optional "Mark as done" button. |
| 6 | Subjects | Open a subject | List of subjects with an update count. Tapping one shows that subject's updates for the selected week. |

## States (every data screen)

| Screen | Loading | Empty | Error |
| --- | --- | --- | --- |
| Planner | Skeleton rows | Mascot, "Nothing due this week", button "Add an update" | Message and "Try again" button |
| Subjects | Skeleton rows | "No subjects set up yet" | Message and "Try again" |
| Details | Skeleton | Not applicable | "This update is no longer available" with a Back button |
| Add or edit | Save button shows a spinner and is disabled | Not applicable | Form stays filled in; a snackbar explains the error |

**Validation (Add or edit):** title is required (3 to 80 characters), subject and type are required, due date and time are required, details up to 500 characters, source up to 60 characters. Messages appear under the field, in plain words, and only after the user has touched the field or pressed Save.

## Guest mode

- Guest sees the planner with built-in sample data and a slim banner: "Demo data. Sign in to see your class."
- If a guest taps the add button, a bottom sheet appears with "Sign in" and "Not now".
- Guests cannot open the edit form.

## Motion

Keep it light and use Flutter's built-in transitions: page slide for pushed screens, bottom sheet slide-up, a small fade when a list loads, a short check animation when an item is marked done. No decorative animation.

## Responsive behavior

- **Phone (under 600 px wide):** bottom navigation and the floating add button.
- **Tablet and larger (600 px and up):** a left navigation rail replaces the bottom bar, and the content sits in a centered column with a maximum width of about 720 px. Forms open as a centered dialog.
- Check every screen at 360 x 800 and at 412 x 915, and in landscape.

## Accessibility

- Text and tap sizes as above; every icon-only button has a label.
- Type is shown by text as well as color.
- Check text contrast on the tinted chips during design review.

## Reference

The existing prototype (`due_this_week_cross_platform_responsive_app1.html`) is kept only as a palette and mascot reference. Use it for structure and style only; the new design is original.
