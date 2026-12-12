# Clinic Booking: product requirements

**Status:** First draft, written 2026-12-06 from the set-up conversation. Not yet reviewed line by line.
**Owner:** `product-manager`. Priya's guidance in section 1 overrides everything else in this
document and is changed only by Priya.

"Clinic Booking" is a working name, not a brand. The product has no name yet.

## 1. Guidance from the founder

In Priya's words (2026-12-06):

> I want to build an online booking and intake app for small independent physical therapy clinics in the
> US, the ones with one to five therapists. Patients book online, fill in their intake forms on their
> phone before the visit, and get reminders so they actually show up. Clinics lose a fortune to no-shows
> and the front desk spends half the day on the phone. I'd call it a success if 50 clinics are paying for
> it a year from now.

> I know HIPAA is a thing but I honestly don't know what it means for me. Later on I'd maybe like AI to
> summarize the intake form for the therapist.

Rules and constraints Priya stated:

- It is "physical therapy" or "PT" here, never physiotherapy. The first visit is an "evaluation" or
  "eval". The "plan of care" is the course of visits. A "no-show" is not the same as a "late cancel".
- First customers are in the United States.
- It runs on AWS ("I got AWS credits through an accelerator").
- A monthly subscription per clinic. The price is not set.
- The company will be a Delaware C-corp; Priya is in Ohio. A small pre-seed round is planned.
- On the double entry, said after clicking through the product-vision mock-ups (Priya, 2026-12-12): "30
  second entries a day is more than my old front desk would have put up with for long. Marking came /
  no-show / late cancel twice is the part they'd drop first. I don't want that hidden, but I do want it
  written down as the thing to test with real clinics before we build the front desk side." The 30 is the
  team's estimate for a made-up ordinary day, not checked with a clinic (see
  `experiments/product-vision/README.md` and open question 29).

What Priya told us about the work, from nine years managing a PT clinic's front desk:

- "Phones open at 7:30. New patients get a paper packet, or a PDF by email that hardly anyone fills in
  beforehand, so they arrive, sit with a clipboard for fifteen minutes and the therapist starts late. We
  check insurance before the first visit, by phone or on the payer's website. Most patients come twice a
  week for six to eight weeks, so booking is really booking a run of visits, not one."
- "No-shows and late cancels, mostly around the third or fourth visit once they feel a bit better. And the
  visits the insurer authorized run out and nobody notices until a claim is denied."
- "The scheduling in our records system was built around the therapist's notes, not the front desk.
  Reminders went out as one text the day before and the patient couldn't reply to it."
- About her old clinic's records system (Priya, 2026-12-12): "the visit had to be on the schedule before the
  therapist could open a note for it. And it could repeat an appointment weekly, but twice a week meant
  setting up two repeating series, one for each day."

## 2. What it is

An online booking and intake app for small independent physical therapy clinics in the US, with one to
five therapists. Patients book online, fill in their intake forms on their phone before the visit, and get
reminders. It is meant to cut no-shows and the time the front desk spends on the phone.

## 3. The goal

50 clinics paying for it a year from now, which is December 2027. (from the founder)

No other measure was discussed. How no-shows or front-desk phone time would be measured is an open
question.

## 4. Who it is for

- **The patient** (from the founder). Wants to book a visit and get the paperwork done without a phone
  call or a clipboard. Today: a paper packet, or a PDF by email that hardly anyone fills in beforehand.
- **The front desk** (from the founder, who did this job). Wants a full schedule, patients who arrive
  ready, and fewer phone calls. Today: half the day on the phone; a schedule built around the therapist's
  notes; insurance checked by phone or on the payer's website; authorized visits that run out unnoticed.
- **The therapist** (from the founder). Wants to start the evaluation on time. Today: starts late while
  the patient finishes a clipboard. Later, perhaps, reads an AI summary of the intake form.
- **The clinic, which pays** (from the founder: a monthly subscription per clinic). Who at the clinic
  decides to buy was not discussed. In a clinic this size it is probably the owner, who is often a
  therapist (general knowledge, not checked; see open questions). The person who pays is not the person
  who uses it most.

## 5. What it does

Requirements are added here as they are agreed. Each has an ID, a priority (`Must`, `Should`, `Could`) and
an acceptance criterion that can be tested.

| ID | Requirement | Priority | Acceptance criterion |
| :--- | :--- | :--- | :--- |
| BOOK-01 | A patient can book a visit with a clinic online. | Must | **Part set 2026-12-12** (Priya, product-vision mock-ups; see "Added 2026-12-12" below): on a phone screen from 320 to 440 CSS pixels wide, every question, choice and button on every booking page is fully visible and can be used without sideways scrolling. **The rest is still to be defined** (see open questions 5 and 6). |
| INTAKE-01 | A patient can fill in the clinic's intake forms on their phone before the visit. | Must | **Part set 2026-12-12** (Priya, product-vision mock-ups; see below): on a phone screen from 320 to 440 CSS pixels wide, every question, choice and button on every step of the form is fully visible and can be used without sideways scrolling, so a patient can get from the first step to "send". **The rest is still to be defined** (see open question 8). |
| REMIND-01 | A patient gets reminders of upcoming visits. | Must | To be defined (see open questions 9 and 10). |
| INTAKE-02 | AI summarizes a completed intake form for the therapist. Priya said "later on" and "maybe". | Could | To be defined (see open question 12). |
| DESK-01 | The front desk has one screen for today's visits that shows, before the phones get busy, who has confirmed, who has said they can't make it, who has not answered, and whose intake form is not done. New 2026-12-12. **Gated:** see below and open question 29. | Should | Confirmed by Priya on the product-vision mock-ups, 2026-12-12 (picture: `design/product-vision/j3-1-today.html`). Tested with the clinic's data on a day with at least 7 visits: (1) opened at 7:30 AM, with no click, search or filter, the screen lists every visit that day in time order with the patient, the therapist, and for each visit a reply status of confirmed, can't make it or no answer; (2) the counts at the top add up to the number of visits listed, each visit counted once; (3) each patient who has an intake form to do shows whether it is done or not done, and a visit that needs no form shows that; (4) a patient who replied after the screen was loaded appears after the screen is refreshed, and the screen says when it last updated; (5) a patient who cannot be texted is never shown as confirmed. What the screen may show about each patient, who may see it, and where it faces is not part of this criterion (open question 30). |

**Added 2026-12-12, after Priya clicked through the product-vision mock-ups**
(`experiments/product-vision/README.md`; pages in `design/product-vision/`). Only what she settled is above.

- **DESK-01.** In her words: "the front desk's Today screen is right, that is the screen I wished I'd had:
  who confirmed, who can't make it, whose form isn't done, all before the phones get busy." She confirmed the
  screen as a picture. Three things limit it. (a) The front-desk side is **not built, and no plan for it is
  approved, until real front desks have been asked about the double entry** (assumption 2, open question 4,
  open question 29). (b) The reply statuses only exist if a patient can reply to a reminder, which Priya has
  not yet decided (open question 9); until then "can't make it" has nothing to come from. (c) The mock-up's
  Today screen lists today's visits from Clinic Booking's own copy of the schedule, which is the arrangement
  chosen for the picture and not a decision (open question 4). The mock-up also shows "texts stopped" as a
  fourth reply group and open times; she did not comment on those, so they are not in DESK-01.
  `hipaa-compliance-expert` and `physical-therapy-practice-expert` have not yet reviewed this requirement.
- **Phones.** Priya opened the mock-up's patient pages on her phone and found them cut off on the right: "the
  choice labels and the 'Next' link run off the edge, so a patient couldn't finish." She asked for it to be
  fixed. That makes "nothing cut off on a phone" her standard. The range of 320 to 440 CSS pixels is the
  team's wording of it (320 is also the width WCAG 2.2 AA's reflow rule uses), not a number she gave. The
  criterion is in BOOK-01, INTAKE-01 and section 6. Fixing the mock-up pages is a separate job and is not
  done by this edit.

## 6. Targets that apply to everything

- Devices: patients use their phone (from the founder). What the front desk uses was not discussed; a desk
  computer is assumed, and that is an open question.
- **Patient pages on a phone** (set by Priya on the product-vision mock-ups, 2026-12-12; the pixel range is
  the team's wording): on a phone screen from 320 to 440 CSS pixels wide, every question, choice and button on
  every page a patient uses is fully visible and can be used without sideways scrolling. Test at 320, 390 and
  440 pixels wide, in portrait.
- Region and language: United States. Languages other than English were not discussed.
- Accessibility: WCAG 2.2 AA. This is the team's default target; Priya has not yet been asked about it.
- Speed and availability: not discussed. Open question.

## 7. Rules and standards that apply

Detail, sources and what could not be confirmed are in `research/2026-12-06-domain-brief.md`. None of this
has been reviewed by a lawyer.

- **HIPAA** (45 CFR parts 160 and 164; regulation text read on eCFR, 2026-12-06). The company handles
  patient information on behalf of clinics, which on the text of the definition makes it a business
  associate. That requires a written business associate agreement with each clinic and with each
  subcontractor that handles patient information (AWS among them), the Security Rule's safeguards, and
  notice to the clinic of a breach within 60 calendar days at the latest.
- **AWS's HIPAA terms** (AWS HIPAA Eligible Services Reference, last updated 2026-11-16; read 2026-12-06).
  Patient information may go only into services on AWS's list, and only after the AWS business associate
  agreement is in place.
- **The FCC's rules on automated calls and texts** (47 CFR 64.1200, as amended effective 2026-11-25; read
  on eCFR, 2026-12-06). Reminder texts need the patient's consent or must fit the healthcare exemption,
  which limits content, length and frequency and requires an opt-out by replying STOP.
- **Carrier registration for business texting** (AWS End User Messaging SMS user guide; read 2026-12-06).
  Registration can take several weeks and has fees.
- **Medicare's and insurers' rules on plans of care and authorized visits** (42 CFR 410.61 and 424.24(c);
  CMS Therapy Services page; read 2026-12-06). Clinics follow these; the product does not bill. They
  matter if the product tracks a plan of care or authorized visits.
- **State privacy and practice laws.** Not researched. They depend on which states come first.

Added 2026-12-12 from five research notes. The lines above are unchanged; what follows adds to them. Short
names used from here on: the *runs note* (`research/2026-12-12-run-of-visits-and-authorization-gap.md`), the
*records-system note* (`research/2026-12-12-records-system-schedule-connections.md`), the *reminders note*
(`research/2026-12-12-reminders-no-shows-and-intake-completion.md`), the *texting note*
(`research/2026-12-12-texting-registration-and-reminder-rules.md`) and the *AWS note*
(`research/2026-12-12-aws-running-cost-and-hipaa-list.md`). How sure each finding is uses the notes' own
words: *read* is a page opened on 2026-12-12 through a fetch tool that returns a summary, not the raw page;
*excerpt* is a search result or a summary; *not settled by reading* means only AWS, a lawyer or a clinic can
settle it. None of this has been reviewed by a lawyer. The texting note's author is `legal-privacy-advisor`,
who says it is not a lawyer and the note is not legal advice.

- **The FCC healthcare exemption has a condition the lines above leave out** (texting note; 47 CFR
  64.1200(a)(9) lead-in; read on eCFR's own rendering service, 2026-12-12; the page showed no "up to date as
  of" date, and the latest amendment it cited was 91 FR 67219, 2026-10-26). The exemption holds only if the
  text is not "charged to the called person or counted against the called person's plan limits on minutes or
  texts". Ordinary 10DLC texts are billed to the patient's plan like any text (general knowledge, not
  checked), and the product cannot know whether a plan is unlimited, so the exemption may not be available
  at all. The limits in the lines above (one message a day, three a week, 160 characters, the listed
  purposes) are conditions of the exemption. On the text as read, a patient's prior express consent does not
  carry them; HIPAA, the carriers' rules and the opt-out rules still apply, and state texting laws are not
  researched. A lawyer must confirm all of this.
- **"Cancel" is a legal stop word** (texting note; 47 CFR 64.1200(a)(10), as amended, read 2026-12-12). A
  sender relying on consent may name the reply words that count as an opt-out, and "cancel" is one of the
  seven standard ones ("stop", "quit", "end", "revoke", "opt out", "cancel", "unsubscribe"). The note's
  reading is that a patient who replies CANCEL to call off a visit may have opted out of all texts. A lawyer
  confirms.
- **The court decision** (texting note; read: the syllabus and parts of the slip opinion on supremecourt.gov,
  2026-12-12). *McLaughlin Chiropractic Associates, Inc. v. McKesson Corp.*, No. 23-1226, decided 2025-06-20,
  6 to 3: in enforcement proceedings, whether brought by the government or by a private party, a district
  court is not bound by the FCC's interpretation of the statute. Whether that reaches the healthcare
  exemption itself is not answered in the pages read (opinion pages 7 to 17 and the dissent were not read).
  A question for the lawyer.
- **Carrier registration, more detail** (texting note; AWS End User Messaging SMS user guide and price page,
  read 2026-12-12). Who registers is *not settled by reading*: the AWS guide says nothing about a company
  texting for other businesses. The texting note's lean, moderate confidence, is one registered brand per
  clinic in the clinic's legal name and tax ID, with the company as reseller. Three other providers say so
  plainly (excerpt). An AWS Support case would settle it. Fees read: $4.50 one-time per company, $41.50
  optional vetting, $2 or $10 a month per campaign, $1 a month per number; a $50 one-time fee is postponed.
  Time: AWS's own pages disagree (the overview says up to 4 weeks for the campaign; the campaign form page
  says review takes "at least 4 to 6 weeks"); the note plans on 5 to 8 weeks or more per registration. The
  campaign form needs public terms, a privacy policy, a screenshot of how the patient agrees, and real
  sample messages. AWS's list of use cases has no healthcare one.
- **AWS's HIPAA list, newer version** (AWS note; read 2026-12-12). It now says "Last Updated: December 9,
  2026"; the version in the line above said November 16, 2026. The two were not compared line by line. On the
  list as read: Lambda, API Gateway, Aurora, S3, Cognito, End User Messaging (texts only, no voice or
  WhatsApp), SES, Secrets Manager, KMS, CloudWatch and CloudWatch Logs, CloudTrail, CloudFront, WAF, and the
  container services. **Unclear from the list's wording, not shown to be off it:** Amazon EventBridge
  Scheduler (the entry says only "Amazon EventBridge"), Amplify Hosting (the entry is "AWS Amplify Console"
  only) and the RDS Data API (no separate entry). Whether CloudFront's flat-rate plans are covered is also not
  stated. Until AWS confirms, the rule stands that patient information goes only into services clearly on the
  list.

## 8. Out of scope

Nothing ruled out yet.

Priya has not asked for billing, insurance claims, clinical notes or a connection to a clinic's records
system. Whether any of these is in or out is open question 4.

## 9. Riskiest assumptions

Things that must be true for this to work and that nobody has checked yet. Each is a candidate for the
`run-experiment` skill, cheapest first.

| # | We are assuming… | If we are wrong… | Cheapest way to find out |
| :--- | :--- | :--- | :--- |
| 1 | A small clinic will pay a monthly subscription for booking, intake and reminders when the all-in-one tools it could buy (Jane, PtEverywhere, WebPT and, added 2026-12-12, Prompt) already include them. | Nobody buys, however well it is built. | Ten conversations with clinic owners and front-desk managers about what they use and pay for now, then a price put in front of them. Competitor set checked on vendor pages 2026-12-12; see the findings below the table. |
| 2 | The front desk can use it without it being connected to the clinic's records system, where the schedule lives today. | Every visit is typed in twice, and the front desk drops it within a week. | Ask five front-desk managers which system holds their schedule and whether they would run a second one. Read what the common records systems allow other software to connect to (done 2026-12-12; see below). **Added 2026-12-12, Priya's ruling: this is tested with real clinics before the front-desk side is built; no plan for that side is approved until it has been. See below and open question 29.** |
| 3 | Patients who ignore a PDF sent by email will fill in a form on their phone when a text asks them to. | The clipboard stays, and the main promise to the clinic fails. | A clickable mock-up of the form on a phone, tried by five people. Ask clinics that already use online intake what share of patients finish it. (No published figure found 2026-12-12; see below.) |
| 4 | Better reminders, ones a patient can reply to, cut no-shows around the third and fourth visit by enough for a clinic to notice. | The saving that justifies the subscription is not there. | Read the published studies first. Then count no-shows before and after at one pilot clinic. (Studies read 2026-12-12; see below.) |
| 5 | A one-person company can meet a business associate's duties under HIPAA and get registered for texting, in time and at a cost the price can carry. | Launch slips, or the cost of doing it properly breaks the price. | Desk research on what each step takes, then one paid hour with a lawyer who works with healthcare software companies. (Texting and cost desk research done 2026-12-12; see below. The business associate duties and the lawyer hour are not covered.) |

### Where the assumptions stand, 2026-12-12

Added from the five notes named in section 7. Nothing here is decided; "research recommends" means awaiting
Priya.

1. **Assumption 1, competitors** (runs note; read on vendors' own pages; nobody used any product). The list
   was missing Prompt, and Prompt is the strongest overlap found. Prompt documents booking a run of visits
   ("bulk schedule recurring weekly or bi-weekly visit series in one step", May 2026 update; read) and
   tracking authorized visits with alerts before unit limits are exceeded (June 2026 update; read; the
   "green, yellow, red" low-visits wording is excerpt only). Its patient-side booking of several follow-up
   visits comes from a 2022 blog page updated 2026-08-26; whether that is current was not checked. Jane
   documents a repeat-booking tool that is general, not tied to a plan of care, and staff-only (read), and no
   warning (read: it "doesn't send notifications when a prior authorization is close to expiring"). WebPT
   documents the warning (read) but nothing on booking a run. PtEverywhere documents neither, but does
   document reminders a patient can reply to and intake at booking (read). By the note's own rule, booking a
   run and warning on authorized visits are each "partial" (two of four), not a clear gap. "Not stated"
   means not on the pages opened, not "cannot". Still unknown: whether any of the four counts visits used and
   visits scheduled separately. Prompt is a PT records system, so it competes with the clinic's records
   system, not only with booking. Research recommends not making either capability the headline difference;
   awaiting Priya. Whether a clinic will pay is untouched by this; the ten conversations are still the way
   to find out.
2. **Assumption 2, connection** (records-system note; read on vendors' own pages; no vendor contacted).
   Connection is not available for a first version on what the vendors publish: none of the four (0 of 2
   needed, by the note's rule) publishes a way for outside software to both read and write appointments that
   a one-person company can get. Jane has no public API; its approval-only partner programme is "launching
   soon", its appointment access is read-only as far as the page summaries showed, and it says posting into
   its calendars "is not supported" (read; re-read in a browser before anyone relies on "read-only").
   WebPT's published connections are for registration, billing and documents, not scheduling; Prompt and
   PtEverywhere state nothing (read, by absence). "Not stated" is not "not possible"; a private route may
   exist. Not tested: CSV export, Zapier-style connectors, other records systems (for example Clinicient,
   Raintree, Net Health) and paper. So the assumption in practice becomes: a front desk will run a second
   place for online bookings. Only clinics can answer that. Research recommends the first version stand
   beside the records system, with connection a later question; awaiting Priya (open question 4).
   **Added 2026-12-12, after Priya's review of the product-vision mock-ups** (journey 4, page
   `design/product-vision/j4-3-to-enter.html`). The mock-up shows the records system as the schedule, with all
   the copying visible, as Priya chose. The team's estimate, not checked with any clinic: about 30 second
   entries on a made-up ordinary day (7 visits, 1 new patient asking online, 1 phone booking, 2 moved or
   missed visits), plus 3 looks and 1 file; marking each visit came, no-show or late cancel a second time
   is 7 of the 30 and the biggest daily load. Priya's judgment, one person's from nine years at one front
   desk: "30 second entries a day is more than my old front desk would have put up with for long. Marking
   came / no-show / late cancel twice is the part they'd drop first. I don't want that hidden, but I do want
   it written down as the thing to test with real clinics before we build the front desk side." So: **a
   gate. No plan for the front-desk side is approved until real front desks have been asked** (the question
   is open question 29). By the experiment's own rule this reaction is a "Not yet" for journey 4; Priya chose
   to test it with clinics rather than redesign it, and said one round of changes is enough. The assumption
   is not settled either way.
3. **Assumption 3, intake completion** (reminders note; abstracts read). No published figure for intake
   forms finished before a visit was read on a primary source, for PT or any close setting. The nearest,
   26.4% of 750 patients aged 65 or older finishing a pre-visit questionnaire in a patient portal (Naimark
   2024, abstract read), is a different kind of form, an older group and not PT. Vendor figures of 65% to
   90% are excerpts from marketing with no method given. So this is not settled by reading; only a pilot
   clinic can show it, and "patients arrive with forms done" is not a promise to lead with yet. Left: the
   mock-up test with five people (it shows whether the form is usable, not how many finish) and what share
   of new patients finished the emailed PDF at a real clinic, Priya's included. Also, a text carrying the
   intake link is not clearly inside the FCC's healthcare exemption (texting note), so it likely needs the
   patient's consent (open question 9).
4. **Assumption 4, reminders** (reminders note; abstracts read, no full text). Supported, against sending no
   reminder: four sources agree that a text reminder cuts missed visits (Cochrane 2013, general outpatient;
   Robotham 2016, no-show 15% against 21%, general; Guy 2012, general; Taylor 2012, two hospital outpatient
   PT departments, 679 patients, no-show 11% against 16%, and cancellations did not differ). Fairly sure of
   the direction; low confidence on the size at a US private PT clinic, because every comparison was against
   nothing or against a phone call and few were American. Several reminders against one: one review's
   abstract says several are better, with no size or count; low to moderate. **Nothing read** on: reminders
   a patient can reply to (the 15-20% to 5-8% figure is a vendor's claim); the third or fourth visit (the
   Taylor trial found the first appointment, the evaluation, the riskier one, which differs from what Priya
   saw); late cancel as its own result; or a better pattern against the plain one-way text the day before,
   which is what Priya's old clinic already sent. Only a pilot clinic's own counts, by visit number, with
   no-shows and late cancels kept apart, can settle those.
5. **Assumption 5, texting and cost** (texting note and AWS note). *Texting:* who registers is not settled by
   reading; per clinic is probable (moderate confidence) and an AWS Support case would settle it. Time is 5
   to 8 weeks or more per registration, possibly for every new clinic, which makes it a sales and onboarding
   problem and not only a launch problem (research recommends a new clinic start on email reminders; the
   sales pitch should not promise texts on day one; awaiting Priya). Registration fees are small ($3 to $11 a
   month per registration, read). *Running cost* (AWS note; AWS pages read through the fetch tool; medium
   confidence): on its base case, about $75 a month at 1 clinic, $390 at 10 and $1,720 at 50, which is $39
   and $34 per clinic, 49% and 43% of Jane's $79 plan. That is "a problem" under the note's own rule. Texts
   are the largest line, about 92% of the bill at 50 clinics; the AWS services themselves are small. The
   volume assumptions behind the estimate are unchecked (open question 26). *Not covered by any note:* the
   business associate's duties under HIPAA and the lawyer hour. Of the AWS services in the stack, three are
   unclear on the HIPAA list (section 7).

**Where the notes disagree.** Recorded, not resolved.

- **The reply word "cancel".** The reminders note suggests patients can reply to cancel and that a "cancel"
  reply be treated as a cancellation made at that moment. The texting note says "cancel" is a legal opt-out
  word, so it must never be a reply keyword, and a "cancel" reply should be treated as an opt-out with an
  alert to the front desk; it suggests "N" for "can't make it". The texting rules belong to
  `legal-privacy-advisor`; what the product does on a reply is Priya's decision.
- **Texts per visit.** The AWS note's cost base case is three a visit (two reminders and a confirmation).
  The texting note recommends about one: one confirmation per run of visits and one reminder the afternoon
  before each visit, no second morning-of reminder by default. The reminders note suggests a second reminder
  only for the evaluation and, if a pilot shows it, the third and fourth visits. The limit is for
  `legal-privacy-advisor`, the cost for `aws-architect` and `finance-advisor`, and the number is Priya's.
- **Whether the three-a-week limit is a legal ceiling.** The reminders note and the AWS note treat the
  exemption's limit of one a day and three a week as likely binding (the AWS note says the base case "is
  likely not allowed without the patient's separate consent"). The texting note's reading is that with the
  patient's prior express consent those limits do not apply under the federal rule, but recommends staying
  inside them by design anyway. A lawyer confirms.
- **How long registration takes.** The AWS note's roadmap item says the AWS guide gives up to about six
  weeks end to end. The texting note read the same guide and found the pages disagree (up to 4 weeks for the
  campaign on one page, at least 4 to 6 weeks of review on another), and plans on 5 to 8 weeks or more. Not
  reconciled; an AWS Support case would.
- **Is texting cheap?** The texting note says the registration fees "fit easily" in the price, but it did
  not read the price of a text. The AWS note read it ($0.01195 a text outbound) and finds texts the largest
  cost. These measure different things and are both kept.

## 10. Open questions

1. **The name.** "Clinic Booking" is a working name. (Priya)
2. **The price**, and whether it is per clinic whatever the size or varies by number of therapists.
   (Priya, with `business-strategist` and `finance-advisor`)
   - Added 2026-12-12 (AWS note, medium confidence; prices read on AWS's pages, volumes assumed; texting note
     for the competitor range). Competitors charge about $79 to $199 a month; Jane's $79 plan includes text
     reminders and covers one practitioner with a charge for each one added. On the AWS note's base case the
     running cost is about $39 a clinic at 10 clinics and $34 at 50 (49% and 43% of $79), mostly texts. With
     one reminder per visit and one confirmation per run it is about $20 and $15.50 (26% and 20%); the note
     calls these "tight", though $15.50 is under the note's own $15.80 line for "the price can carry it", so
     that label is the note's and not reconciled. Its low case (1 therapist, 1 text a visit) is 15% and 9%;
     its high case (5 therapists, 3 texts a visit) is 76% and 70%. If each clinic must register its own
     texting number and campaign, add about $11 a clinic a month. AWS credits hide all of this until they run
     out. The note says the price and the number of texts per visit are the same question and should be
     answered together, and that per-therapist pricing would follow the cost better than one flat price
     because texts grow with visits. Both are recommendations, awaiting Priya. Still open: the price itself,
     flat or per therapist, and the unchecked volumes (question 26).
3. **Who at the clinic decides to buy**, and what they check first. (Priya; real clinics;
   `sales-advisor`)
4. **Does this replace the scheduling in a clinic's records system, sit beside it, or connect to it?**
   This shapes almost everything. (Priya; an experiment; see assumption 2)
   - Added 2026-12-12 (records-system note; read on vendors' own pages). Connect: not realistic for a first
     version, since none of Jane, WebPT, Prompt or PtEverywhere publishes a way for outside software to both
     read and write appointments that a one-person company can get (Jane's is read-only and approval-only;
     the other three state nothing). "Not stated" is not "not possible", and no vendor was asked. Research
     recommends: sit beside the records system for the first version, standing on its own, and treat a
     connection as a later stage; not replace, because the records systems hold notes and billing, which
     Priya has not asked for, and a clinic is unlikely to drop one for a booking tool (the note's reasoning,
     not tested with any clinic). Awaiting Priya's decision. The cost of "beside" is that the front desk
     enters or confirms a booking in two places; whether that is tolerable is not settled by reading
     (assumption 2). Also found (runs note): every authorized-visits warning found lives inside a records
     system, so question 11 depends on this one. Left to find out: which records system the first clinics use
     (question 22) and whether a front desk would run a second place.
   - Added 2026-12-12 (product-vision mock-ups; Priya). **Still open.** For the mock-ups only, Priya chose
     that the records system stays the schedule and the copying is shown in full ("I'd rather see it
     honestly"); that is the picture, not the answer. She reacted to the cost of "beside": about 30 second
     entries on a made-up day is "more than my old front desk would have put up with for long", and marking
     each visit's outcome twice is "the part they'd drop first". She asked for it to be tested with real
     clinics before the front-desk side is built; that is question 29 and the gate in assumption 2. What she
     told us about her old clinic's records system (Priya, 2026-12-12; one system, others may differ): "the
     visit had to be on the schedule before the therapist could open a note for it. And it could repeat an
     appointment weekly, but twice a week meant setting up two repeating series, one for each day." Where it
     bears: because the visit had to be on the schedule before a note, a clinic's records system will want
     every visit entered whatever Clinic Booking does, which is the reason the mock-up keeps it as the
     schedule (the practice expert's reasoning, not tested with a clinic); and it is why a twice-a-week run
     is two entries there (question 5).
5. **Booking a run of visits.** Priya said booking is really booking a run of visits. Does a patient book
   the whole run online, or only the evaluation, with the front desk booking the rest? (Priya;
   `physical-therapy-practice-expert`)
   - Added 2026-12-12 (runs note; read on vendors' own pages). Booking a run is not unusual: Jane's repeat
     tool and Prompt's series booking are staff-only, and Prompt's 2022 page describes patients booking
     several follow-up visits in one flow (current status not checked). So this question is about what
     clinics want, not what is possible. Priya to say.
   - Added 2026-12-12 (product-vision mock-ups; Priya's account of her old records system, 2026-12-12). In
     her old system a twice-a-week run was two repeating series, one per day, so a run of 12 visits is
     entered there as an eval plus 2 series. The mock-up draws a patient asking for the whole run, as a
     request, but that is the picture and not Priya's answer. The therapist sets how often and for how long at
     the eval, so the run asked for online may be wrong; the mock-up shows the cost of a changed plan (3 times
     a week for 4 weeks instead of twice a week for 6: 5 series changes here and the same 5 in the records
     system). Still open: does the patient ask for the whole run, or only the eval, with the run set after the
     therapist has seen the patient?
6. **Which visits can a patient book online** without the front desk approving them, and how does the
   clinic's availability get into the product? (Priya)
   - Added 2026-12-12 (records-system note). With no connection to the records system the product cannot see
     the clinic's schedule, so the clinic must tell it when it is free. Research recommends the clinic say
     which times patients may book online, so the product never needs to read the clinic's schedule; for the
     mock-ups to test. Awaiting Priya.
7. **No-shows and late cancels.** Where does a clinic draw the line between them, and should the product
   record them, charge for them, or only report them? (Priya; real clinics)
8. **Intake forms.** Whose forms: each clinic's own, or a standard set? Do they include insurance details
   and a photo of the insurance card? (Priya)
9. **Reminders.** How many, when, by text, email or both, and can the patient reply to confirm, cancel or
   rebook? Priya disliked a single text the day before that could not be replied to; they have not yet
   said what the product should do instead. (Priya; `legal-privacy-advisor` on the texting rules)
   - Added 2026-12-12. **What is known.** Text reminders beat none (reminders note, abstracts read; see
     assumption 4). Nothing read shows that letting a patient reply cuts no-shows, so the reply option rests
     on Priya's complaint and on a front desk wanting to refill a cancelled slot, not on evidence. Timing:
     one review found no significant difference between 24, 48 and 72 hours ahead (abstract read). The number
     of texts per visit drives the cost (about $0.012 a text, AWS note) and, if the FCC healthcare exemption
     is relied on, its limit of one a day and three a week; with the patient's consent the texting note reads
     that limit as not applying under the federal rule, a lawyer to confirm. A patient on twice a week has
     two visits a week, so the budget is tight either way. "Cancel" cannot be a reply keyword (section 7).
     Texts with an intake link and "you missed your visit" texts are not clearly inside the exemption (the
     first unclear, leaning outside; the second outside or at best unclear), so the texting note puts them on
     the patient's consent; confirmations and reminders fit the exemption's listed purposes as written.
   - **Research recommends; awaiting Priya.** Texting note: a consent box on the booking form, not
     pre-ticked, with booking working without it and email only for a patient who does not tick it; one
     confirmation when the run is booked, with the intake link if forms are due; one reminder the afternoon
     before each visit with reply options (C to confirm, N for "can't make it", which alerts the front desk
     and offers a rebooking link or the clinic's phone number); no morning-of reminder by default; a
     missed-visit text off by default, never mentioning a fee; one short acknowledgment to a reply. The
     reminders note adds a second reminder only for the evaluation, and the third and fourth visits if a
     pilot shows it, and says no screen should promise a percentage. The two notes differ on a few points
     (section 9, "Where the notes disagree").
   - **Left for Priya:** how many texts per visit and when; whether the evaluation gets a second reminder;
     whether a clinic can turn on the missed-visit text; what a "can't make it" reply does at the desk; text,
     email or both. **Left for a lawyer** (question 25): whether consent is enough for each kind of text,
     and whether a booking confirmation, a patient's reply and our answer count toward the three a week.
   - Added 2026-12-12 (product-vision mock-ups; Priya). **The "cancel" reply: liked, not decided.** The
     mock-up (`j3-u-stopped.html`, and the box at the top of `j3-1-today.html`) treats a "cancel" reply as a
     request to stop texts, leaves the visit unchanged, and tells the desk to call the patient. Priya on
     it: "The 'cancel' reply warning is something I'd never have thought of." She did not say the product
     should do this. It rests on the texting note's reading of the FCC rule (section 7), which a lawyer must
     confirm (question 25), not on Priya's decision or on a clinic's experience. It is the side the mock-up
     took in the disagreement in section 9 ("The reply word 'cancel'"). To confirm later with Priya: when a
     patient replies "cancel", should the product stop their texts, leave the visit as it is, and alert the
     front desk to call? Also not decided, and drawn in the mock-up only as a picture: the reply letters C
     and N, how a patient whose texts stopped turns them on again (START), and whether they still get email.
10. **Who sends the texts:** the company on behalf of every clinic, or each clinic under its own
    registration? (`legal-privacy-advisor`; `aws-architect`)
    - Added 2026-12-12 (texting note and AWS note; AWS pages read). Narrowed, not settled. The exemption
      needs each text to carry the clinic's name, so a single registration in the company's name would be
      sending in someone else's name. The texting note's lean, at moderate confidence: each clinic is its own
      registered brand in its legal name and tax ID, with the company recorded as reseller, one campaign and
      at least one number per clinic. AWS's guide does not say; three other providers say so (excerpt). **Not
      settled by reading;** an AWS Support case (question 23) would settle it. It matters to the price: about
      $11 a clinic a month and about $59 one-off each (AWS note), and every new clinic would wait weeks for
      its texts. Toll-free numbers as a faster route were not researched. Registering anything costs money
      and needs Priya's explicit yes.
11. **Insurance checks and authorized visits.** Priya named both as part of the work and the second as a
    common failure. Is checking insurance, or warning when authorized visits are running out, part of this
    product? (Priya; `business-strategist`)
    - Added 2026-12-12 (runs note; read on vendors' own pages). Still not a requirement; Priya has not said
      it is in. What is known: the warning exists in two of four products (WebPT, Prompt; Jane says it does
      not send one, PtEverywhere states nothing), so if it is in, it matches the market and is not a
      difference. Every warning found sits inside a records system, so whether it works at all depends on
      question 4: a warning that cannot see the records system's authorization data means typing visit
      counts twice. Checking insurance was not researched. Not known from any vendor page: whether a "visits
      left" count includes visits already done, visits already on the schedule, or both; what happens to it
      when a patient cancels visit four; and how each product treats a no-show against a late cancel. Only
      front desks can say. Questions for them are in question 27.
    - Added 2026-12-12 (product-vision mock-ups). Both were left out of the mock-ups on purpose, and Priya
      did not ask for them there. In a real clinic the insurance check sits between the desk accepting a
      request and the evaluation; it is not drawn. The visit numbers on the mock-up's screens ("7 of 10") show
      only a place in the run and must not grow into authorization tracking unless Priya says it is in.
12. **The AI summary.** If it is built: does the therapist always see the patient's own answers beside it,
    is it ever shown to the patient, and which AI service may be used for patient information? These are
    decisions, not yet rules. (Priya; `hipaa-compliance-expert`; `security-engineer`;
    `legal-privacy-advisor`)
13. **How patients sign in**, if at all, to book or to fill in a form. (the first plan; `ui-ux-designer`;
    `security-engineer`)
    - Added 2026-12-12. Two things bear on it, neither decided. The texting note's recommended default has
      booking work without the patient ticking the text-consent box, and links in texts carry only a random
      token on the product's own domain (a design suggestion). Prompt's patients book with no account (runs
      note, read). For the first plan.
14. **Which states first.** State privacy and practice rules differ. (Priya; `legal-privacy-advisor`)
15. **Languages other than English**, and patients who are children, whose forms a parent fills in. Not
    discussed. (Priya)
    - Added 2026-12-12. The mock-ups do not cover booking for a child or for someone else. Still open.
16. **Speed and availability targets**, and what the front desk uses (desk computer, tablet). Not
    discussed. (Priya; `aws-architect`)
    - Added 2026-12-12. Every clinic-side page in the mock-ups is drawn at desk width on the team's
      assumption of a desk computer; Priya did not comment on it. Still open. Where the front-desk screen faces
      is question 30.
17. **How success is measured** beyond the count of paying clinics: no-show rate, forms completed before
    arrival, phone time. (Priya; `product-manager`)
    - Added 2026-12-12 (reminders note). Research suggests counting at a pilot clinic: the no-show rate and
      the late-cancel rate separately, by visit number in the plan of care, and the share of new patients who
      finish forms before the evaluation. Awaiting Priya.
18. **The business associate agreement** the company offers clinics, and whether the company is a business
    associate at all, need a lawyer. (a lawyer; `hipaa-compliance-expert` writes the brief)
19. **The technology stack is provisional.** Recommended at set-up, accepted by Priya, to be confirmed or
    changed by the first approved plan: a phone-friendly website in TypeScript with React and Next.js;
    AWS Lambda; PostgreSQL on Amazon Aurora's serverless option; Amazon S3; Amazon Cognito for staff
    sign-in; AWS End User Messaging and Amazon SES for texts and email; Amazon EventBridge Scheduler. The
    monthly cost was first estimated on 2026-12-12 (question 2). (`aws-architect`; the first plan)
    - Added 2026-12-12 (AWS note; prices and the HIPAA list read on AWS's pages through the fetch tool; a raw
      download should confirm the figures the plan leans on). The note recommends no change to the core
      (Lambda, Aurora PostgreSQL, S3, Cognito, End User Messaging, SES). Three services are unclear on the
      HIPAA list, not shown to be off it (section 7). Research recommends, awaiting the first plan and
      Priya: a scheduled EventBridge rule that runs a sender instead of EventBridge Scheduler; hosting the
      Next.js site on CloudFront, S3 and Lambda instead of Amplify, until AWS confirms; and reaching Aurora
      through the RDS Data API only if AWS confirms it is covered, otherwise about $33 a month for a network
      gateway. Aurora's auto-pause lowers the cost before there are clinics but adds 15 to 30 seconds to the
      first request after a quiet spell; the note suggests measuring it before the plan commits. Some items
      are not priced (a test environment, AWS support plans, security tooling, the AI summary). Questions
      for AWS are in question 24. The set-up stack in `CLAUDE.md` still names EventBridge Scheduler; no
      approved plan exists to revise on this account.
20. **Where the company is registered to do business and what taxes apply to a subscription sold from
    Ohio by a Delaware company.** Not known. (an accountant; `finance-advisor` writes the question)
21. **The money.** How much AWS credit there is and when it expires, how much money there is to spend
    before the pre-seed round, and how much Priya hopes to raise. Not discussed. (Priya)
22. **Which records systems do the first ten target clinics use, and is the schedule really kept there**
    (or on paper, or in a separate calendar)? Which plan are they on? Added 2026-12-12 (runs note and
    records-system note; not settled by reading). Only the clinics can say. It settles whether the four
    systems researched are the right ones (the market guess is Priya's, unchecked; others such as Clinicient,
    Raintree and Net Health were not covered), and feeds questions 4 and 11. Priya's own answer is the
    cheapest start: which of the four did her clinic use, and what could it export? (Priya; real clinics;
    `sales-advisor`)
    - Added 2026-12-12. On 2026-12-12 Priya described what her old system could and could not do (question
      4) but did not say which system it was or what it could export. Still open.
23. **Who registers for texting: an AWS Support case.** Added 2026-12-12 (texting note; not settled by
    reading). The question to put to AWS: must each clinic be registered as its own brand with the company
    as reseller and a campaign and number per clinic, or may the company register once; which use case to
    choose; and whether toll-free verification is an accepted and faster alternative. A reply settles it. The
    note says filing the case is free and is not a registration; registering anything still needs Priya's
    explicit yes. (`legal-privacy-advisor`; `aws-architect`; Priya to say go)
24. **Questions for AWS about the HIPAA list and one price.** Added 2026-12-12 (AWS note; a candidate for a
    short check, not an experiment). Is EventBridge Scheduler covered by the "Amazon EventBridge" entry? Is the
    RDS Data API covered by the "Amazon Aurora" entry? Is Amplify Hosting the listed "AWS Amplify Console", and
    are its bundled database and sign-in covered? Are CloudFront's flat-rate plans covered? Are inbound texts
    to a 10DLC number charged, and at what rate (not found; estimated at the outbound rate)? Separately,
    `hipaa-compliance-expert` is asked whether a schedule that carries only an ID and a fire time holds
    patient information. And one experiment candidate: does Aurora wake from auto-pause in about 15 seconds
    when called from a Lambda, as AWS's guide says; a measured time under about 30 seconds would settle
    whether auto-pause can stay on. (`aws-architect`; `hipaa-compliance-expert`)
25. **Questions for a lawyer on texting.** Added 2026-12-12 (texting note; reminders note). Five, worded in
    the texting note: (a) is the patient's consent on the booking form enough for confirmations,
    reminders, intake-form links and missed-visit texts, and does the draft consent wording need changes;
    (b) may the company also rely on the healthcare exemption for a patient who gives no consent, given the
    "plan limits" condition; (c) do automatic answers to a reply count toward one a day and three a week,
    and does a reply option such as "reply C to confirm" fit when STOP must be honored; (d) between the
    company and each clinic, who is responsible for compliance, and what should the clinic terms say about
    consent records and liability; (e) which state texting laws to check first (Ohio and the first states
    sold into; Florida, Oklahoma and Washington were named, none researched). Also open: how far *McLaughlin*
    reaches the healthcare exemption, and how far the exemption's carve-out for HIPAA "health care messages"
    reaches for anything that reads as marketing. The file `research/legal-questions.md` does not exist yet.
    This is separate from question 18. (a lawyer; `legal-privacy-advisor` writes the brief)
    - Added 2026-12-12 (product-vision mock-ups' notes), two more: (f) is consent given by phone and recorded
      by the front desk enough, and what must be recorded; also whether START is enough to turn texts back on
      and whether a patient who stopped texts may still get email reminders; (g) does the consent wording
      "usually 2 texts a week while you have visits, plus a short answer when you reply" describe the
      frequency adequately once automatic answers are counted, and at three visits a week, when "2 a week" is
      no longer true. Also whether treating "cancel" as a stop word is right (question 9).
26. **The volume assumptions behind the cost estimate are unchecked.** Added 2026-12-12 (AWS note; medium
    confidence). They are the AWS note's, not Priya's: therapists per clinic (1, 3 or 5; base 3), visits per
    therapist per week (50), texts per visit (1 or 3), new patients a month (10, 30 or 50), replies (half of
    reminders), one 160-character text each, and the database's hours awake and the number of requests (the
    note's estimates, not measured). Priya can correct the first four from her own clinic. The verdict that
    texts are the main cost does not depend on the estimated items. (Priya; `finance-advisor` to fold the
    corrected figures into the price model)
27. **What only Priya and real clinics can answer.** Added 2026-12-12 (runs note, records-system note and
    reminders note). For Priya, from nine years at the desk: where did your clinic draw the line between a
    no-show and a late cancel; how many reminders went out per visit, and did patients reply by phone
    instead; roughly what share of new patients finished the emailed PDF; how many steps did booking a
    twice-a-week run take in your system, and did it stop or warn you when the run went past the authorized
    visits; did the warning count visits done or visits scheduled, and which did you need; what did you do
    with the authorization count when a patient cancelled visit four. The same questions go to the first
    clinics. A pilot clinic is the only place to measure: today's no-show and late-cancel rates by visit
    number, whether a reply pattern beats a one-way text, the share of new patients who finish forms before
    arriving, and what the clinic counts as a late cancel. (Priya; real clinics; `sales-advisor`)
28. **Desk checks the notes left undone.** Added 2026-12-12. Each could move a finding. Runs note: Prompt's
    help material, PtEverywhere's help centre, WebPT's "authorizations in the scheduler" article (would not
    load) and Jane's authorization guide in full. Records-system note: re-read Jane's "read-only" in a
    browser; whether any clinic can export its schedule. Reminders note: Robotham's full text for the effect
    of several reminders and what a reply is; the UNLV thesis PDF for the reminder-method finding; Thomas
    2025 on the journal's page. Using any product hands-on needs a trial or a clinic's own login and Priya's
    yes. (`product-manager` to hand to the main session for the `run-experiment` skill, if Priya wants them)
29. **How much double entry will a front desk accept, and can marking each visit's outcome twice be avoided
    or dropped?** Added 2026-12-12 from Priya's review of journey 4 (assumption 2, question 4). **A gate:** no
    plan for the front-desk side (DESK-01 and anything that needs the desk to copy bookings across) is
    approved until this has been asked of real front desks. What is known: the team estimates about 30 second
    entries on a made-up ordinary day, 7 of them marking each visit came, no-show or late cancel in both
    systems; the estimate is not checked with any clinic. Priya's judgment: more than her old front desk would
    have put up with for long, and the marking is the part they would drop first. She does not want it hidden.
    Experiment, for the main session's `run-experiment` skill: show at least five front-desk managers (not
    all from Priya's old clinic) the table "Everything that is typed twice" and the made-up day on
    `design/product-vision/j4-3-to-enter.html`, and ask for each row whether their desk would keep doing it
    for a month, and how many second entries a day they would stop at. What would settle it: a number from
    each, and which rows they drop first. If the outcome marking is the row dropped, the follow-on question
    is whether the no-show and late-cancel counts (question 7, question 17, journey 5's counts, not yet
    confirmed) can still be right without it, and whether the product could take the outcome from somewhere
    else or ask for it less often. (Priya; real clinics; `sales-advisor` for finding them;
    `physical-therapy-practice-expert`)
30. **Who at the clinic sees what, and what may the clinic-side screens show.** Added 2026-12-12 from the
    product-vision mock-ups' notes; none of it was decided and Priya did not comment. (a) Which roles (front
    desk, therapist, owner) see which screens; the mock-up shows one menu per role. (b) Whether the front desk
    may see the health answers on a completed intake form in order to file it, or only whether it is done.
    (c) Who files the completed intake form in the clinic's chart, the front desk or the therapist. (d)
    Whether a link in a text alone is enough to open a patient's intake answers (also question 13). (e) How
    long unfinished answers and reply records are kept. (f) Whether the Today screen's patient names are
    acceptable where patients and visitors can see the screen, and where it faces (also question 16). Owners:
    (c) Priya; the rest `hipaa-compliance-expert` and `security-engineer`, with a professional in health
    privacy law for (b). DESK-01 is not final until (b) and (f) are answered.
31. **What is a patient told when a visit is moved, and by whom?** Added 2026-12-12 from the mock-ups' notes.
    The mock-up sends no message when the desk moves a visit (the desk tells the patient on the phone), and
    sends a reminder only for the new time. Whether the product should text or email a moved visit, and
    whether such a message counts toward the texting limits, is open. (Priya; `legal-privacy-advisor`;
    see questions 9 and 25)

## Change log

- 2026-12-06: first draft from the set-up conversation.
- 2026-12-12: added what the five research notes of 2026-12-12 found and left open, each with its note and
  how sure it is. Section 7: the FCC exemption's "plan limits" condition, "cancel" as a stop word,
  *McLaughlin*, carrier registration detail, and AWS's HIPAA list as updated 2026-12-09 with three services
  unclear. Section 9: Prompt added to assumption 1; findings for assumptions 1 to 5; a record of where the
  notes disagree. Section 10: added to questions 2, 4, 5, 6, 9, 10, 11, 13, 17 and 19; new questions 22 to
  28. Nothing deleted or renumbered; section 1, the requirements table and section 8 not changed; no
  acceptance criterion written; no research recommendation recorded as decided.
- 2026-12-12 (later): Priya clicked through the product-vision mock-ups; recorded only what her words settle.
  Section 5: new DESK-01 (front-desk Today screen, Should, gated); phone criterion added to BOOK-01 and
  INTAKE-01 (the rest of each still to be defined); note on what is and is not confirmed. Section 6: patient
  pages on a phone, 320 to 440 CSS pixels, nothing cut off. Section 9: assumption 2 row and finding record her
  ruling that the double entry is tested with real clinics before the front-desk side is built (a gate).
  Section 10: added to questions 4, 5, 9, 11, 15, 16, 22 and 25; new questions 29 to 31. Not decided and left
  open: the reminder pattern, the "cancel" handling, journey 1's order of the work, the intake questions, the
  owner's screens. Nothing deleted or renumbered; section 1 and section 8 not changed.
- 2026-12-12 (last): section 1 added to at Priya's instruction ("yes, 'add them' to my section of the
  requirements"). Two additions, in her words and dated: what her old records system required and could do,
  and her ruling on the double entry, with a line saying the 30 is the team's unchecked estimate. Nothing in
  section 1 reworded or removed; nothing else in this document changed.
