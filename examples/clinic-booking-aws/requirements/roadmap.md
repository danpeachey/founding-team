# Clinic Booking: roadmap

**Status:** Approved 2026-12-12 **Written:** 2026-12-12, from the requirements, the first research and the
product-vision mock-ups. **Kept by:** `product-manager`.

This is the order to build in, not a commitment and not a plan. Each stage starts with `/plan-feature`.

## In plain words

- **Before anything is planned:** ten conversations with real clinics, five front desks and five owners,
  using the mock-ups and a price. They answer the two things nobody can answer from a desk: will a front
  desk run a second system beside its records system, and will an owner pay. You ruled the first must be
  tested before the front-desk side is built, and decided the conversations come before stage 1 is
  planned too, because the answer could change what stage 1 should be.
- **Stage 1 is the intake form on a phone.** One pilot clinic sends a new patient a link, the patient
  fills in the form before the eval, staff see who is done, and the therapist reads it first. It is the
  only stage that holds whichever way the conversations come out, and everything later stands on what it
  lays down (sign-in, keeping each clinic's information apart, the agreements).
- **Stage 1 is unlikely to earn money by itself.** Every competitor already has intake forms. It is a
  free pilot that shows whether patients finish the form, and you have accepted that it is unpaid.
- **Stage 2 is the one a clinic is most likely to pay for:** reminders a patient can answer, shown on the
  front desk's Today screen, the screen you said you wished you'd had. It only works if every visit is in
  Clinic Booking, which is the double entry you judged too much to last, so it waits for the
  conversations.
- **Stage 3 is asking for visits online.** It comes last because the closest competitor already does it
  and the therapist sets the plan of care at the eval.
- **Two long waits start early:** a lawyer's review before any real patient's information goes in, and
  registering to send texts, which takes 5 to 8 weeks or more.

## Decisions for you

The four decisions the draft asked for were made on 2026-12-12 and are recorded under "Decided". One
thing is still open and is yours:

1. **Who is the pilot clinic?** Not chosen. You will ask your old clinic first. Nothing in stage 1
   depends on the answer until real patients are involved.

Each of these will also need your explicit yes when it is reached, because it costs money or is hard to
undo: forming the company, the paid hour with a lawyer, accepting AWS's agreement, sending the question to
AWS Support, each texting registration, publishing a website, and the first real patient at a named
clinic.

## The stages

| # | Stage | At the end of it… | Covers | Find out first | Size |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Forms before the eval | A new patient finishes the clinic's intake form on a phone from a link the clinic sends; staff see who is done; the therapist reads it before the eval. | INTAKE-01 | A, B, C, D, E (below) | Large |
| 2 | Reminders they can answer, on the desk's Today screen | A patient replies to a reminder to confirm or say they can't make it, and the front desk sees every reply and every unfinished form on one screen before the phones get busy. | REMIND-01, DESK-01 | A, B, F, G, H | Large |
| 3 | Ask for visits online | A patient asks for an eval, and perhaps a run of visits, online from times the clinic has opened; the front desk accepts the request and enters it in the records system. | BOOK-01 | A, I | Medium |

### Stage 1: Forms before the eval

- **Why first:** it is the only stage that works whether or not a front desk will accept double entry,
  and it tests whether patients who ignore a PDF will finish a form on a phone (assumption 3). It also
  carries the foundations every later stage needs, which is why it is large.
- **In it:** journey 2 of the [mock-ups](../design/product-vision/index.html), a patient finishes the
  intake form and can come back to it; the therapist's view of the finished form; and a plain list for
  staff of who is done. The link goes by email, and the desk can say it aloud or hand over a card.
- **Left for later, on purpose:** booking, reminders, texts, the Today screen, a photo of the insurance
  card. The clinic keeps booking by phone in its records system exactly as now, and keeps a paper packet
  for patients who do not finish or have no email.
- **Has to be in from the start:**
  - each clinic's information kept apart from every other clinic's (`security-engineer`,
    `aws-architect`);
  - one sign-in per person, with roles for front desk, therapist and owner, a second sign-in step and
    automatic sign-out (`security-engineer`, `hipaa-compliance-expert`);
  - a record of who opened or changed which patient's form (`security-engineer`,
    `hipaa-compliance-expert`);
  - a patient link that needs a second proof, such as a date of birth, and stops working after a set
    time (`security-engineer`);
  - no patient information in logs, emails or error reports, and only AWS services on AWS's HIPAA list
    (`security-engineer`, `aws-architect`);
  - the eval recorded as a visit with its time and therapist, so later stages do not rebuild it
    (`software-engineer`);
  - a way to return or destroy a clinic's information when it leaves (`hipaa-compliance-expert`).
- **Before the first real patient's information goes in** (`hipaa-compliance-expert`,
  `legal-privacy-advisor`, `security-engineer`): the company exists and can sign; a lawyer has reviewed
  the agreement with clinics; AWS's agreement is accepted; the pilot clinic has signed; a written risk
  analysis, a breach procedure and a return-or-destroy procedure exist; the built stage has been reviewed
  for security and for HIPAA with no must-fix findings; and you have said yes for that named clinic.
  Until then, made-up patients only.
- **To start it, type:** `/plan-feature let a new patient fill in the clinic's intake form on their phone
  from a link the clinic sends, let staff see which forms are done, and let the therapist read a finished
  form before the evaluation, for one pilot clinic`

### Stage 2: Reminders they can answer, on the desk's Today screen

- **Why second:** no-shows are the loss you named first, and this is the stage a clinic is most likely
  to pay for (`business-strategist`'s judgment, not tested). It is second, not first, because it needs
  every visit to be in Clinic Booking, and that is the double entry.
- **In it:** journey 3 of the mock-ups, the front desk's morning; the confirmation and reminder texts
  with replies C and N; stopping texts when a patient asks; email for patients who do not agree to texts.
- **Left for later, on purpose:** patients asking for visits online. The desk tells Clinic Booking which
  visits exist, by whatever way the conversations show a desk will accept.
- **Has to be in from the start:** the patient's agreement to texts, recorded; every text limited to the
  clinic's name, the time and a link or reply; a "stop" obeyed at once (`legal-privacy-advisor`); the
  Today screen never showing health answers, and never bringing back a shared sign-in
  (`hipaa-compliance-expert`).
- **Starts early:** registering to send texts needs a company, a cleared name, a public website with
  terms and a privacy policy, and then 5 to 8 weeks or more. It should begin while stage 1 is being
  built. Each registration costs money and needs your yes.
- **To start it, type:** `/plan-feature send patients a reminder they can reply to, and show the front
  desk today's replies and unfinished forms on one screen`

### Stage 3: Ask for visits online

- **Why last:** it saves phone time but adds typing, the closest competitor already documents it, and
  whether a patient asks for the whole run or only the eval is not decided.
- **In it:** journeys 1 and 4 of the mock-ups, with the owner choosing which times patients can ask for.
- **Has to be in from the start:** adults asking for themselves only, at first; a rule for how long an
  unanswered or declined request is kept (`legal-privacy-advisor`).
- **To start it, type:** `/plan-feature let a patient ask for an evaluation online from times the clinic
  has opened, and let the front desk accept it`

## Still to find out

| | We do not know yet… | It blocks | Cheapest way to find out | Who |
| :--- | :--- | :--- | :--- | :--- |
| A | Will a front desk run a second system, how many second entries a day will it accept, and can its records system export the day's schedule? | 2 and 3; may change 1 | Five conversations with front desks, using the mock-ups | You, prepared by the team |
| B | Will an owner pay, how much, and for which stage? | 2; informs 1 | Five conversations with owners, with a price in front of them | You, prepared by the team |
| C | What is in a real intake packet, which forms need a signature, and how is a finished packet filed? | 1 | Your old clinic's blank packet (blank only) | You |
| D | Is the company a "business associate", is the agreement with clinics sound, and may the front desk see a patient's health answers in order to file the form? | Real patients in 1 | One paid hour with a lawyer who works with healthcare software companies; the questions are written | A lawyer |
| E | What must a patient prove, besides holding the link, to open the form, and how long does the link work? | Planning 1 | Decided in stage 1's plan | The team; your decision |
| F | Who registers to send texts: the company once, or each clinic? | 2 | A free question to AWS Support, sent from your AWS account | The team drafts; you send |
| G | Is the wording patients agree to enough, is agreement taken by phone enough, and must replies be kept? | 2 | The same lawyer; the questions are written | A lawyer |
| H | What will the product be called? | The public website and the texting registration in 2 | A shortlist and a trademark search | You, with `marketing-expert` |
| I | Does a patient ask for the whole run of visits online, or only the eval? | 3 | Your call, then the five front desks | You |
| J | How long from a clinic's yes to its first paid month, and how many clinics a month can you bring on? | The goal of 50 paying clinics by December 2027 | Measured on the pilot clinic | You, with `sales-advisor` |

Also not checked: whether patients finish a form sent by email (stage 1 itself measures it); the visit and
text volumes behind the running-cost estimate; the government's own HIPAA guidance pages, which refuse
automated reading; state rules.

## Not building yet

- **The AI summary of the intake form (INTAKE-02).** You said "later, maybe".
- **Insurance checks and warnings when authorized visits run low.** Not asked for, and two competitors
  document the warnings.
- **A connection to a records system.** None of the four publishes one a small company can get. Revisit
  if the conversations find a schedule export.
- **Billing, claims and clinical notes.** The records system does these.
- **A photo of the insurance card, or any uploaded file.** Kept out of stage 1 on security grounds.
- **Booking or filling in a form for a child or another person.** Changes who agrees and who may see what.
- **The owner's counts of no-shows and late cancels.** Shown in the mock-ups; you did not comment, and
  there is no requirement behind them yet.
- **A message to the patient when a visit is moved.** Open question 31.
- **A price page, and any claim of "HIPAA compliant" or of a no-show figure.**

## What this rests on

- The mock-ups and their write-up: [`design/product-vision/`](../design/product-vision/index.html),
  [`experiments/product-vision/README.md`](../experiments/product-vision/README.md).
- The research notes dated 2026-12-12 in [`research/`](../research/README.md).
- [`requirements/main_prd.md`](main_prd.md), sections 1, 5, 9 and 10.

Stage 1 rests on your own account of the clipboard problem and on the mock-ups you confirmed on your
phone; that patients will finish the form is a guess. Stage 2 rests on your reaction to the Today screen,
one person's from one clinic, and on published studies that reminders cut missed visits (abstracts read);
that a clinic will pay, and that a desk will enter the visits, are guesses. Stage 3 rests on the least. The
sizes are the engineers' comparison of the stages with each other, not estimates of time.

## Where the specialists disagreed

- **What comes first.** `business-strategist`: hold the conversations before planning anything, then
  build reminders and the Today screen as the first, paid stage, with intake inside it, because no owner
  will pay for forms alone. `product-manager`, `aws-architect`, `software-engineer`, `security-engineer`,
  `hipaa-compliance-expert` and `legal-privacy-advisor`: forms first, because it holds whichever way the
  double-entry test comes out and carries the foundations. Recommended: both, in sequence: conversations
  first, then forms as an unpaid pilot. **Priya decided (2026-12-12):** conversations first, then forms.
  "I take the strategist's point that forms alone won't be paid for, and I'm fine with stage 1 being
  unpaid."
- **Email or text for the link in stage 1.** `physical-therapy-practice-expert`: a text is why patients
  open things, and an email may repeat the failure of the emailed PDF. `product-manager` and
  `legal-privacy-advisor`: email first, because texting cannot be registered in time. Recommended: email
  in stage 1, with the link also said aloud or handed over on a card, and the pilot counting how many
  finish. **Priya decided (2026-12-12):** by email.
- **Whether reminders can stand apart from the Today screen and from online requests.**
  `product-manager` proposed four stages with online requests second. `software-engineer` and
  `aws-architect` pointed out that reminders depend on the desk entering every visit, which is the same
  double entry; `business-strategist` and `physical-therapy-practice-expert` would put reminders ahead of
  online requests. Recommended: three stages as above. **Priya decided (2026-12-12):** reminders and the
  Today screen together, before online booking.
- **The size of stage 1.** `product-manager`: medium. `aws-architect` and `software-engineer`: large,
  because everything is built for the first time in it. Recorded as large.

## Decided

- 2026-12-12: "I don't want that hidden, but I do want it written down as the thing to test with real
  clinics before we build the front desk side." (Priya, on the double entry)
- 2026-12-12: "Yes, the ten conversations come first." They come before stage 1 is planned. (Priya)
- 2026-12-12: "Yes, stage 1 is the intake form only, by email, as a free pilot with one clinic." And: "I
  take the strategist's point that forms alone won't be paid for, and I'm fine with stage 1 being
  unpaid." (Priya)
- 2026-12-12: "Yes, reminders and the Today screen together, before online booking." (Priya)
- 2026-12-12: "Yes, that amount of typing passes, and ask the five front desks anyway." Stage 1's desk
  typing passes the double-entry gate; it is still put to the five front desks. (Priya)
- 2026-12-12: "The pilot clinic stays open for now; I'll ask my old clinic first." (Priya)
- 2026-12-12: "With those answers recorded, I approve the roadmap." (Priya)

## Change log

- 2026-12-12: first draft.
- 2026-12-12: Priya's five answers recorded; approved by Priya.
