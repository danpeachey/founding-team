# Product-vision mock board: notes

Experiment: `experiments/product-vision/README.md`. Open the board by double-clicking `index.html`. Everything is made up.
"OQ" means an open question in `requirements/main_prd.md` section 10. The team's research on texting is
`research/2026-12-12-texting-registration-and-reminder-rules.md`.

Status: reviewed by four specialists and by Priya on 2026-12-12, with one round of changes (see the two "Changed after…" sections below). Her verdict on each journey is in `experiments/product-vision/README.md`.

Open questions used on the pages: OQ 4 (replace, sit beside or connect to the records system), OQ 5 (a patient books the
whole run or only the eval), OQ 6 (which visits a patient can book online, and how availability gets in), OQ 7 (no-shows and
late cancels), OQ 8 (what the intake forms hold), OQ 9 (reminders), OQ 10 (who sends the texts), OQ 13 (how patients get
in), OQ 16 (what the front desk uses), OQ 17 (how success is measured), OQ 25 (questions for a lawyer on texting).

## Pages, by journey (38 pages; the six marked NEW were added in the fix pass)

| Page | What it shows | Requirement or open question |
| :--- | :--- | :--- |
| `index.html` | The tour; the three kinds of note; which made-up date each journey sits on; buttons that do nothing are marked | all |
| **Journey 1: a patient asks for a run of visits (phone)** | | BOOK-01, OQ 4, 5, 6 |
| `j1-1-pick-time.html` | Pick an eval time from times the clinic opened | BOOK-01, OQ 6 |
| `j1-2-run.html` | "Has your doctor told you how often to come?" with two equal choices; preferred days and times; "these visits are a request" box above the 12 dates; Not decided yet on the whole run | BOOK-01, OQ 4, 5 |
| `j1-3-details.html` | Details, optional insurance, text consent box not ticked ("usually 2 texts a week"); who sends the texts is not decided | BOOK-01, OQ 8, 9, 10, 25 |
| `j1-4-sent.html` | Request sent, "not booked yet", eval and request shown apart, lock-screen preview of the one text | REMIND-01, OQ 9, 10 |
| `j1-4b-email-only.html` | Box left unticked: email only; whether she can reply is not decided; turning texts on later needs her to agree again (not decided) | REMIND-01, OQ 9, 10 |
| `j1-5-texts.html` | Every text with a character count: confirmation, reminder, answers to C, N, STOP, HELP, and "other times" | REMIND-01, OQ 9, 25 |
| `j1-u-times-gone.html` | Unhappy path: the times are gone, next best offered (the page the "other times" link opens) | BOOK-01, OQ 6 |
| **Journey 2: a patient finishes the intake form (phone), five steps** | | INTAKE-01, OQ 8, 13 |
| `j2-0-link-gate.html` | Link from the text; how she proves it is her is a labelled placeholder | OQ 13 |
| `j2-1-details.html` | Step 1: details already known are not asked again; emergency contact | INTAKE-01, OQ 8 |
| `j2-2-today.html` | Step 2: where it hurts, pain today, best and worst, when and how it started, goal | INTAKE-01 |
| `j2-3-history.html` | Step 3: who sent her, earlier PT or scans, work or car accident, conditions checklist, medicines, allergies | INTAKE-01 |
| `j2-3b-screening.html` NEW | Step 4: six safety questions, "not sure" allowed | INTAKE-01 |
| `j2-4-review.html` | Step 5: look it over, "Change" links, what still happens at the clinic, send | INTAKE-01 |
| `j2-5-done.html` | Forms sent, the first visit restated, bring ID and insurance card, sign the clinic's own forms | INTAKE-01 |
| `j2-u-come-back.html` | Unhappy path: stopped halfway, back hours later to the same place | INTAKE-01, OQ 13 |
| `j2-u-not-saved.html` | Unhappy path: a step cannot be saved, nothing pretends it was | INTAKE-01 |
| `j2-u-visit-changed.html` | Unhappy path: the link is for a visit moved (to an open time) or canceled; how long answers are kept is not decided | INTAKE-01, OQ 4 |
| **Journey 3: the front desk's morning (desk)** | | OQ 4, 7, 9, 16 |
| `j3-1-today.html` | Today: replies add up to 7, form not done counted apart, call and clipboard prompts, a key for arrived / canceled in time / moved, open times | OQ 4, 6, 9, 16 |
| `j3-2-run.html` | One patient's whole run of 12 visits; marking came, no-show, late cancel, canceled in time, moved | BOOK-01, OQ 5, 7 |
| `j3-3-therapist.html` | Therapist reads the finished form (the front desk does not open it); no summary | INTAKE-01 (INTAKE-02 left out) |
| `j3-u-stopped.html` | Unhappy path: "cancel" reply = texts stopped, visit NOT changed, call him; a STOP honored | REMIND-01, OQ 9, 25 |
| **Journey 4: the front desk copies a booking across (desk)** | | OQ 4, 5, 22 |
| `j4-1-requests.html` | Requests waiting | BOOK-01, OQ 4 |
| `j4-2-review.html` | Look at the request; check the records system yourself; accept or offer other times | OQ 4, 5 |
| `j4-2b-offered.html` NEW | Desk result of "Offer other times", with a preview of the text Maya gets | OQ 6, 10 |
| `j4-3-to-enter.html` | To enter list (8 patient fields, the eval, 2 repeating series), live tick count, "Confirm to Maya", the full "typed twice" table with a number in every row and a made-up day | OQ 4, 8, assumption 2 |
| `j4-3b-confirmed.html` NEW | Desk result of "Confirm to Maya", with a preview of what Maya gets | OQ 9, 10 |
| `j4-4-phone-booking.html` | Find the patient first; a phone booking typed a second time; days choices | OQ 4, 25 |
| `j4-4b-saved.html` NEW | Desk result of saving Grace's phone booking (email only, no text) | OQ 4, 25 |
| `j4-u-move-visit.html` | Unhappy path: move visit 4 in both places; the wrong reminder if step 2 is skipped | OQ 4, 9 |
| `j4-u-move-done.html` NEW | Done state: Maya's move is no longer waiting | OQ 4 |
| `j4-5-changes.html` | "Changes to make here" at 9:20 AM, oldest first, before Maya's change is finished | OQ 4, 7 |
| `j4-u-plan-changed.html` NEW | Unhappy path: the therapist changes the plan at the eval (3 times a week for 4 weeks); the run changes in both places | OQ 4, 5, 25 |
| **Journey 5: the owner sets up and checks (desk)** | | OQ 6, 7, 9, 10, 17 |
| `j5-1-open-times.html` | Weekly grids of times patients can ask for, for Luis and for Dana | OQ 6, 4 |
| `j5-2-reminders.html` | Fixed text, editable parts (name from the registered names, phone number only), visit lengths (examples), late-cancel line, previews | REMIND-01, OQ 7, 9, 10 |
| `j5-3-counts.html` | "No-shows and late cancels" as separate counts (made-up numbers) | OQ 7, 17 |
| `j5-u-empty-today.html` | Unhappy path: Today with nothing booked | OQ 4 |
| `j5-u-empty-counts.html` | Unhappy path: the same page with nothing booked; zeros mean "not started" | OQ 7, 17 |

## Design choices and why

- **Two structures, kept apart.** Patient pages sit in a phone-width frame with no menu: a patient meets the product
  once, from a link. Clinic pages share one left-hand menu, but each page now shows only the menu of the person in the
  story (front desk, therapist or owner). Which roles see which menus is "Not decided yet", said on every clinic page.
- **The records system stays the schedule** (Priya's choice for the mock-up, OQ 4). It is not a settled decision, and
  the board says so on `index.html`, `j3-1`, `j4-1`, `j4-2` and `j4-3`. An online booking is only a "request", and a
  screen never claims to see the records system.
- **A request, not a plan of care.** The therapist sets how often and for how long at the eval. Maya asks for twice a
  week for six weeks because her doctor's referral says so (`j1-2`). Whether patients ask for the whole run online, or only
  the eval, is not decided (OQ 4 and 5). `j4-u-plan-changed` shows the cost when the plan changes.
- **One answer to "when is Maya texted":** the desk checks the records system, enters the visits, then presses "Confirm to
  Maya". Patient pages say "when the clinic confirms your visits".
- **Typing twice is shown, counted and marked an estimate**, not softened (Priya's decision). `j4-3` now counts every row:
  the patient (10 fields, 4 of them insurance), the looks in the records system, the eval, the run, the form file, marking
  every visit (the biggest daily load), a phone booking, a moved or missed visit, a changed plan, a therapist out, a patient
  who stops early. A made-up day comes to about 30 second entries, plus 3 looks and 1 file. No saving is claimed.
- **Texts:** one confirmation, one reminder the afternoon before each visit, reply C or N, STOP, HELP. Never "cancel" as a
  reply; Clinic Booking treats CANCEL as a request to stop texts. Each text carries only the clinic's name and number, the
  time, a link or reply, and STOP. Links end in a long made-up code. Consent says "usually 2 texts a week while you have
  visits, plus a short answer when you reply". A confirmation sent within a day of a visit replaces that visit's reminder.
- **Lock-screen preview designed as a screen** (`j1-4`, `j4-2b`, `j4-3b`, `j5-2`): the first words are the clinic's name.
- **State is never color alone.** Chips and boxes carry a symbol and a word. New chips: arrived, moved, canceled in time.
- **One primary action per screen**, large touch targets on patient pages.
- **Notes are the same shape everywhere:** "Not decided yet" (dashed), "Estimate" (blue), "Made-up", "For review before
  this is final", and a striped "PLACEHOLDER". Every button that goes nowhere says "(not clickable in this mock-up)".

### Character counts (counted by hand, then checked by pattern search on 2026-12-12 after the edits)

| Text | Characters |
| :--- | :--- |
| Confirmation when the clinic confirms the visits (long link code) | 156 |
| Reminder the afternoon before (Tue Jan 5, Thu Jan 7) | 136 |
| Reminder with a two-digit date (Thu Jan 14, `j4-u-move-visit`) | 137 |
| Answer to C | 113 |
| Answer to N | 92 |
| Answer to STOP | 89 |
| Answer to HELP | 105 |
| "Other times" offer (`j1-5`, `j4-2b`) | 149 |

## Changed after review, 2026-12-12

Done, in the pages named:

- **A1** `j1-2`, `j1-4`, `j4-2`, plus new `j4-u-plan-changed`: the doctor question with two equal choices, preferred days and
  times, the request box above the dates, the Not decided yet note (OQ 4 and 5), and the plan changing at the eval in journey 4.
- **A2** New `j4-4b-saved`, `j4-u-move-done`, `j4-3b-confirmed`, `j4-2b-offered`; `j4-4`, `j4-u-move-visit`, `j4-5`,
  `j4-3`, `j4-2` now lead to them. Nothing in journey 4 drops the desk user into a patient page except a marked link.
- **A3** `j4-3`: complete table, a number in every row, every row an estimate, a made-up day.
- **A4** `j3-1` (what is shown, exactly; no "Read" link; where the screen faces is Not decided yet), `j3-3`, `j4-3`
  (who files the form is Not decided yet), `j2-u-visit-changed`.
- **A5** `j1-3` and the one other place a weekly number appeared (`j1-5`).
- **A6** `index`, `j1-5`, `j5-2`, `j3-1`, `j1-4b`, `j1-3`, `j1-4`, `j3-1` (desk computer assumption, once), `j2-2`, `j2-3`, `j2-3b`.
- **A7** `j1-2`, `j1-4`, `j1-4b`, `j1-5`, `j3-1`, `j5-1` (a grid for Dana as well as Luis), `j4-5`, `j2-u-visit-changed`.
- **A8** `j2-4`, `j2-5`.
- **B, all done:** HELP answer; no legal conclusions on screens; `j5-2` name from registered names and phone-only field;
  START to turn texts back on (Not decided yet); phone consent (Not decided yet, ask a lawyer); one menu per role; long
  link code; no free text in `j3-u-stopped`; a hint about a name without "PT"; call action, clipboard prompt and the new
  statuses on `j3-1`/`j3-2`; the added intake questions and age on `j3-3`; phone booking find-first and day choices; owner
  late-cancel line, visit lengths, renamed "No-shows and late cancels" / "Visits kept", "specialty"; tour bar numbers
  dropped; `index` notes, dates and marked buttons; agent names and shorthand removed from the pages.

Not done, or done differently:

- **The "arrived" status** is drawn as a key entry on `j3-1` (and in the list of statuses), not as a live row, because at
  7:30 AM nobody has arrived yet and the one visit that never came (Tom Brandt, `j4-5`) must not show as arrived. The
  "Arrived" button itself is not drawn.
- **The visit lengths** are on `j5-2` (clinic rules) and not on `j5-1`, because they appear in the lines the desk enters.
- **The intake form grew from four steps to five** (new `j2-3b-screening`) to keep each step short.
- **The "other times" offer is a new text** (149 characters) that Journey 1 did not have. It follows from A2.
- **At three visits a week** the consent's "usually 2 texts a week" is no longer true; this is noted on `j4-u-plan-changed`.

## Changed after Priya's review, 2026-12-12

**The phone fault: patient pages cut off on the right.** Nobody on the team has yet seen these pages on a real phone or in
a browser. The fix is by construction (every known cause removed in `styles.css`; no page HTML needed changing), and
Priya's phone is the test. Do not call it fixed until she has opened the pages again.

Priya has now opened the patient pages on her phone and confirmed they fit and nothing is cut off. She also saw that the
"Chosen" label showed a tick, a wrong character and then "hosen". Cause: in `styles.css` the escape `\00a0` was followed
directly by "C", a hexadecimal digit, so CSS read `\00a0C` as one character. Corrected by putting a space after the escape
(with a comment beside the rule). No other `content:` string had the fault. Priya then confirmed it: "The Chosen label
looks right now."

What changed, and the cause each change removes:

- `.phone` no longer has `overflow:hidden` (it silently clipped anything too wide). It is `width:100%;max-width:390px`; the
  head carries its own rounded corners. At 480px and below the frame, border and radius are switched off.
- `fieldset` has `min-width:0` (its browser default, min-content, let it grow past the screen).
- `.choice`: its text child gets `flex:1 1 0;min-width:0`; on patient pages it is a two-column grid (28px control, then
  text) and the "Chosen" badge, now with a check mark, sits on its own line above the text instead of taking about 70px.
- `.chip` may wrap on patient pages; `.dates li` wraps; `.lock .app` has a gap; every child inside `.phone` has `min-width:0`.
- `.two` uses `minmax(min(100%,300px),1fr)` (300px was wider than a 320px phone's content area).
- Inputs, selects and textareas: `max-width:100%;min-width:0`. `.btn`: `max-width:100%`, text wraps.
- `overflow-wrap:anywhere` on patient pages, `.phone`, text bubbles and the lock screen (the long example link, email addresses).
- `.painrow` is `repeat(auto-fill,minmax(44px,1fr))`, so the 0 to 10 boxes stay at least 44px wide (they were about 43px) and wrap.
- Tour bar on patient pages at 480px and below: one item per line, full width, at least 44px tall, so "Next" is always seen.
- No `overflow-x:hidden` on `html` or `body`, on purpose: that would hide the fault.
- Desk pages: layout untouched. Shared rules that changed (`.two`, `.btn`, inputs, `.lock`, `.sms`, `.dates`) only matter
  when space is short. The new `.choice` layout and the wrapping chip apply to patient pages only. Check `j3-1-today`,
  `j4-3-to-enter` and `index` by eye.

Patient pages checked one by one against a 320px screen (content area about 288px), reading the HTML: j1-1, j1-2, j1-3,
j1-4, j1-4b, j1-5, j1-u-times-gone, j2-0, j2-1, j2-2, j2-3, j2-3b, j2-4, j2-5, j2-u-come-back, j2-u-not-saved,
j2-u-visit-changed. No patient page has a table, an inline width or a fixed width. (`j1-1` through `j2-u-visit-changed` is 17 pages; there is no other page with
`body class="patient"`.)

Still to look at on the phone: the lock-screen preview (`j1-4`) keeps its three-line cut on purpose, as a real lock screen
does, so the end of the text is not shown there; the full text is in the picture's label and on `j1-5`.

**Journey 4 (`j4-3-to-enter`, `index`).** Priya: "30 second entries a day is more than my old front desk would have put up
with for long. Marking came / no-show / late cancel twice is the part they'd drop first." The journey stays as drawn, with
no row or number removed. It is the thing to test with real clinics before the front desk side is built. `j3-1-today` is unchanged
(Priya: it is the screen she wished she had).

## For the write-up

- The **insurance check before the eval is left out on purpose**. In a real clinic it sits between "accept" and the day
  screen (the front desk checks coverage after accepting and before the eval). It is not drawn.
- **A moved visit sends the patient no message**, and none is drawn (`j4-u-move-visit`, `j4-u-move-done`). Maya is told on
  the phone.
- **Booking for a child, or for someone else, is not covered** (open question 15 on children and parents).
- **Visit numbers like "7 of 10" must not grow into authorization tracking.** They are only the place in the run.
- **Two questions for a lawyer:** (1) is consent taken by phone and recorded by the desk enough, and what must be
  recorded; (2) does the consent wording ("usually 2 texts a week while you have visits, plus a short answer when you
  reply") describe frequency adequately once automatic answers to replies are counted, and at three visits a week.
- **Two questions for a professional on health privacy law:** (1) may the front desk see full health answers in order to
  file the form in the chart; (2) is a link alone enough to open intake answers.

## What is unsure: test with a real user first

- **Priya's first read, as the experiment's rule says:** does she find her way through journeys 1 to 3 without asking, and
  is the copying in journey 4 (about 30 a day on the made-up day) something her old front desk would put up with.
- **Patients, not Priya:** whether an older patient or one in pain finishes a five-step form on a phone; whether "These
  visits are a request" is understood, or whether patients think they are booked; whether the unticked text box is noticed.
- **A front desk at 7:30:** whether Today is read at a glance, and whether "Texts stopped" next to "visit NOT changed" is
  clear enough that the desk calls. Also whether a desk interrupted mid-change will come back to "changes to make here".
- **The numbers are estimates:** every count on `j4-3` is the team's, not checked with a clinic. Journey 5 counts are invented.
- **The intake questions** are the designer's guess. Priya's real blank packet has not been compared.
- **Screen reader and keyboard behavior** was not tried: no browser was opened. Contrast and touch targets follow the
  stylesheet but were not measured. Links were checked with a pattern search against the file list, not by clicking.

## For specialists

- **`physical-therapy-practice-expert`:** "eval", "plan of care", "run of visits", "repeating series"; the statuses (came,
  no-show, late cancel, canceled in time, moved); the 24-hour line and the Monday 8:00 problem; the lengths 60 and 45
  minutes; the typed-twice rows and the made-up day; the intake questions, especially the safety questions.
- **`hipaa-compliance-expert`:** what the Today screen shows (names, times, reply status, form done, one phone number);
  the therapist's form screen; whether the front desk may see health answers to file the form; how long reply keywords and
  unfinished answers are kept. Nobody says "HIPAA compliant" anywhere on the board.
- **`legal-privacy-advisor`:** the consent wording on `j1-3`; "cancel" as a stop word; whether answers to C, N, STOP and HELP
  count toward the weekly limit; consent given on the phone (`j4-4`); START to turn texts back on; the email-only fallback;
  the "other times" text.
- **`security-engineer`:** the link-opening step (`j2-0`, OQ 13); link lifetime and how long unfinished answers are kept;
  holding half-finished answers on a shared phone (`j2-u-not-saved`); names on a shared monitor; the link in the text
  carrying only a long random code; roles (desk, therapist, owner) and which menus each sees.
