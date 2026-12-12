# Is this the product Priya means, and could a first customer find their way through it?

**Date:** 2026-12-12 **Status:** Done **Feeds:** what goes in `requirements/roadmap.md` and in what
order; open question 4 in `requirements/main_prd.md` (replace, sit beside or connect); requirements
BOOK-01, INTAKE-01 and REMIND-01.

## In plain words

We wanted to know whether a clickable picture of the whole product is the product Priya means, and whether
a patient, a front desk and an owner could find their way through it. The answer is in two parts. **Yes**
for the front desk's Today screen: "that is the screen I wished I'd had". **Not yet** for copying bookings
across to the records system: about 30 second entries a day (the team's estimate) is "more than my old
front desk would have put up with for long". Recommendation: build the patient side first, and test the
double entry with real clinics before the front-desk side is built. The patient pages are a **yes**: they
were cut off on Priya's phone at first, were corrected, and she confirmed on her phone that they fit and
nothing is cut off.

The question, the decision it feeds and the rule below were written on 2026-12-12 before anything was
designed.

## Question

**The question:** Is this the product Priya means, and could a first customer (a patient on a phone, a
front desk at 7:30 with the phone ringing, an owner) find their way through it?

**The decision it feeds:** what goes in the roadmap and in what order, and whether a first version that
sits beside the clinic's records system, with the records system staying the schedule, is something a
front desk could live with.

**The rule, decided before anything was designed:**

- **"Yes, this is it"**: Priya clicks through journeys 1 to 3 without having to ask where something is and
  recognises them as her front desk's day and her patients; and, having seen everything that is typed
  twice in journey 4, judges the copying something her old front desk would have put up with.
- **"Not yet"**: any one of these, for the journey it concerns: Priya has to ask where to find something;
  she says a screen works "the records system's way" and not the front desk's; or she says the copying in
  journey 4 is more than a front desk would accept. That journey is redesigned, for up to two rounds of
  changes. What is still unsettled after two rounds is written up as a decision for the roadmap.
- Priya's reaction is one person's, with nine years at one clinic's front desk. A "yes" here does not show
  that other clinics' front desks would accept the copying, or that patients would finish the form. Those
  stay open.

**The time limit:** one working session for the board, then up to two rounds of changes.

**The method and why it is enough:** a clickable mock-up (static pages, made-up patients, nothing working
behind them). It answers "is this the picture in the founder's head, and can a person follow it?" without
any product code. It cannot answer whether clinics will pay or whether patients will complete the form.

### The journeys agreed with Priya (2026-12-12)

1. **A patient asks for a run of visits.** Picks an eval time on a phone, asks for twice a week for six
   weeks, sees the one confirmation text they will get. Unhappy path: the times wanted are gone.
2. **A patient finishes the intake form** on a phone the night before the eval, from the link in the text.
   Unhappy path: stops halfway; the link brings them back to the same place.
3. **The front desk's morning.** One screen for the day: who replied to confirm, who can't make it, whose
   form isn't done, which times are open. The therapist sees the completed form before the eval. Unhappy
   path: a patient replies "cancel", which under the texting rules means stop texting, not a visit change.
4. **The front desk copies a booking across.** An online request arrives; the desk accepts it and works
   through a "to enter" list for the records system. Unhappy path: a patient phones to move visit four and
   the change has to be made in both places.
5. **The owner sets up and checks.** Sets which times patients can ask for online and the reminder
   wording; sees no-shows and late cancels as separate counts. Unhappy path: nothing booked yet.

Left out on purpose: the AI summary, billing and claims, insurance checks, authorized-visit alerts, a
price page, any connection to a records system, and any promised percentage.

### What Priya decided and told us before the design (2026-12-12)

- "Yes to the five journeys, and yes, show the records system as the schedule with all the copying
  visible. I'd rather see it honestly."
- Her concern, in her words: "That finding about the front desk entering bookings twice worries me, so I'd
  like the mock-ups to make clear how little double entry there is." The team's answer, which she
  accepted: the mock-ups cannot honestly show it as little; they show the least-typing design and the full
  count of what is typed twice.
- On her old clinic's records system *(from the founder)*: "the visit had to be on the schedule before the
  therapist could open a note for it. And it could repeat an appointment weekly, but twice a week meant
  setting up two repeating series, one for each day."

### Where two specialists disagreed, before the design

- `product-manager`: Clinic Booking holds the schedule; the records system gets only what notes and
  billing need.
- `physical-therapy-practice-expert`: the records system stays the schedule; online bookings arrive in
  Clinic Booking as requests that the desk accepts and copies across. Reason: every visit has to be in the
  records system anyway for the note and the claim, so the first arrangement saves no typing and adds a
  second schedule that can disagree with the therapist's.
- Recommended and chosen by Priya for the mock-ups: the second. It illustrates open question 4; it does
  not settle it.

## What was tried

A mock board of 38 static pages with one shared stylesheet, made-up patients and nothing working behind
them: [`design/product-vision/index.html`](../../design/product-vision/index.html). Open it by
double-clicking. [`design/product-vision/NOTES.md`](../../design/product-vision/NOTES.md) lists every page
with the journey and the requirement or open question it illustrates, and what changed after each review.

In order, all on 2026-12-12:

1. `product-manager` proposed the five journeys and `physical-therapy-practice-expert` estimated what
   would be typed twice. Priya agreed the journeys and chose the arrangement to show (see "Question").
2. `ui-ux-designer` built the board. Its first session was cut off before the tour page, one empty-state
   page and the notes existed; a second session completed it (32 pages).
3. Four specialists reviewed it before Priya saw it: `physical-therapy-practice-expert` (is this how the
   work is done), `hipaa-compliance-expert` (what it shows and implies about patient information),
   `legal-privacy-advisor` (every text message and the consent wording) and `product-manager` (journeys
   against what was agreed, links, consistency). The designer fixed what they found (38 pages).
4. Priya clicked through it on a computer and opened the patient pages on her phone.
5. One round of changes, which Priya said was enough: the patient pages' layout on a phone, and her
   verdict on journey 4 recorded on the page.

6. Priya opened the corrected patient pages on her phone and confirmed they fit. She found one new fault
   the correction had introduced: the "Chosen" label on a picked option showed a tick, a wrong character
   and "hosen". Cause: in the stylesheet a character code ran straight into the letter C and was read
   together with it. Corrected by the designer.

How it was checked: links were checked against the list of files (every link resolves). **No one on the
team has seen the pages in a browser or on a phone**; a headless browser could not be run in this session.
Priya's own click-throughs, on a computer and twice on her phone, are the only times the pages have been
seen rendered. Priya then confirmed the corrected label: "The Chosen label looks right now."

## What was found

### What Priya said (2026-12-12), in her words

> I've clicked through it. The front desk's Today screen is right, that is the screen I wished I'd had:
> who confirmed, who can't make it, whose form isn't done, all before the phones get busy. The 'cancel'
> reply warning is something I'd never have thought of. What's wrong: I opened the patient pages on my
> phone and they are cut off on the right, the choice labels and the 'Next' link run off the edge, so a
> patient couldn't finish. Please fix that. On journey 4: 30 second entries a day is more than my old
> front desk would have put up with for long. Marking came / no-show / late cancel twice is the part
> they'd drop first. I don't want that hidden, but I do want it written down as the thing to test with
> real clinics before we build the front desk side. What's missing: nothing for the picture. One round of
> changes is enough, then let's move on.

After the one round of changes, the same day:

> The patient pages fit on my phone now, nothing is cut off. One new thing though: the little 'Chosen'
> label on the options I've picked now shows a tick, a strange symbol and then 'hosen', with the C
> missing. Please have the designer fix that and update the write-up to say the patient pages are a yes
> once it is.

She did not comment on journey 1's order of the work, the intake questions in journey 2, the reminder
pattern, or the owner's screens in journey 5. Not objecting is not a decision; those stay as open as they
were.

### What the specialists flagged before she saw it (all fixed on the board unless marked open)

- **`physical-therapy-practice-expert`:** journey 1 had the order of the work wrong: the therapist sets
  how often and for how long at the eval, and a desk usually books the eval alone and the run afterwards
  *(general knowledge)*. Now drawn as a choice ("my doctor's referral says twice a week for six weeks" or
  "not sure yet: book my eval") and marked "Not decided yet". **Open.** The "typed twice" count left out
  the biggest daily load, marking every visit came, no-show or late cancel in both systems; the count was
  completed. "Nothing to fill in at the clinic" was untrue and was corrected. The intake questions were
  thinner than a real packet; fuller now, and still the designer's guess until Priya's own blank packet is
  seen. **Open.**
- **`hipaa-compliance-expert`:** no page claims compliance, security or encryption, and no text breaks the
  "say as little as possible" boundary. Three notes said the screens held back more patient information
  than they did; corrected, and the front desk's Today screen no longer links to the full intake form.
  **Open, for a professional:** may the front desk see a patient's full health answers in order to file
  the form in the chart; is a link alone enough to open a patient's intake answers.
- **`legal-privacy-advisor`:** every text shown is 160 characters or fewer and follows the research. The
  consent wording understated how many texts a patient gets and was corrected. Consent taken by phone,
  turning texts back on after a stop, and who registers for texting are marked "Not decided yet". **Open,
  for a lawyer:** is consent taken by phone and recorded by the desk enough, and what must be recorded;
  does the consent wording describe frequency adequately once automatic answers to replies are counted.
  One text ("other times are open", on `j4-2b-offered.html`) was added during the fixes and has **not**
  been reviewed.
- **`product-manager`:** journey 4 had loops and dead ends, the story contradicted itself in six places,
  and several undecided things were drawn as decided. All corrected.

### What the board says about double entry

With the records system staying the schedule, the team's estimate (not checked with any clinic) is about
30 second entries in Clinic Booking on a made-up ordinary day: 7 visit outcomes marked, 13 for one new
patient who asked online, 8 for one phone booking, 2 for moved or missed visits. The full count is on
[`j4-3-to-enter.html`](../../design/product-vision/j4-3-to-enter.html).

### What was not tested

- Whether any front desk other than Priya's old one would accept the copying, or what number they would
  accept.
- Whether patients would finish the form. No patient has seen it.
- Patient pages on any phone other than Priya's. The cut-off she found was removed by changing the layout
  rules that could cause it; no single cause was confirmed.
- Journeys 2 and 5 drew no comment from Priya, for or against.

## Decision

Under the rule set before the design:

- **Journey 3 (the front desk's morning): yes, this is it.** Priya recognised it without prompting: "that
  is the screen I wished I'd had".
- **Journeys 1 and 2 (the patient): yes, after one round.** First "not yet", for one reason: on her phone
  the pages were cut off and "a patient couldn't finish". After the layout was corrected: "The patient
  pages fit on my phone now, nothing is cut off." The wrong character in the "Chosen" label that she then
  found has been corrected, and at her instruction the patient pages are recorded as a yes. This is a yes
  to the picture and to finding one's way through it. She did not comment on the order of the work in
  journey 1 or the intake questions in journey 2, which stay open (open questions 5 and 8).
- **Journey 4 (copying a booking across): not yet.** The copying is "more than my old front desk would
  have put up with for long", and marking each visit's outcome twice "is the part they'd drop first". Priya
  chose not to redesign it and not to hide it. It goes to the roadmap as the thing to test with real
  clinics before the front-desk side is built.
- **Journey 5 (the owner): no verdict.** She did not comment on it.

Overall: the picture is the product Priya means ("what's missing: nothing for the picture"). Whether a
front desk can live with it beside a records system is not settled and cannot be settled by a mock-up.

Recommendation for the roadmap: the patient side (booking request, intake form on a phone, reminders a
patient can answer) does not depend on the double-entry question and can come first. The front-desk side
waits for a test with real front desks.

## What it changes

- **Requirements** (`requirements/main_prd.md`, updated by `product-manager` on 2026-12-12): new DESK-01,
  the front desk's Today screen, with an acceptance criterion, gated on the double-entry test; BOOK-01,
  INTAKE-01 and section 6 gain a criterion that on a phone 320 to 440 CSS pixels wide nothing is cut off
  and nothing needs sideways scrolling; assumption 2 and open question 4 carry Priya's ruling and what she
  told us about her old records system; new open questions 29 (how much double entry a front desk will
  accept, and whether marking each visit twice can be avoided), 30 (who at the clinic sees what) and 31
  (what a patient is told when a visit is moved). The "cancel" reply handling stays under open question 9:
  liked, not decided.
- **The roadmap** (`requirements/roadmap.md`, not yet written): the patient side before the front-desk
  side; a test of the double entry with real clinics as a gate before any plan for the front-desk side;
  "Still to find out" carries the open items above.
- **Follow-up experiment, worded for `/run-experiment`:** "Show the 'to enter' page and the Today screen
  to five people who run a front desk at other small PT clinics. How many second entries a day would they
  accept, which would they drop first, and would they give up marking came / no-show / late cancel in a
  second place if the Today screen still worked without it?" Priya runs the conversations; the team
  prepares them.
- **The roadmap** was written and approved by Priya on 2026-12-12: ten conversations with clinics first,
  then the intake form as an unpaid pilot, then reminders with the Today screen, then online requests.
- **Added to section 1 of the requirements at Priya's instruction ("add them", 2026-12-12):** what she
  told us about her old records system, and her ruling that the double entry is tested with real clinics
  before the front-desk side is built.
