---
name: run-experiment
description: Answer an open question for Clinic Booking with research or a small, disposable experiment before anyone plans or builds around a guess. Load this when a decision rests on something nobody has checked - whether a service, library or approach does what is needed, how a rule or standard applies, whether users can follow a design, whether customers want something - or when plan-feature finds an unknown. Produces a short written record with the question, the evidence and a decision.
---

# Find out before you build

Most expensive mistakes on a project start as a guess that nobody wrote down. This skill turns a guess
into a question, answers it as cheaply as possible, and records the answer where the team will find it.

## When to use this

Whenever a decision depends on something not yet known. For example, on this project:

- When a patient opens a booking link first thing in the morning and the database has paused itself
  overnight, how long do they wait, and is that short enough that they do not give up?
- Will a patient who is sent a text when their evaluation is booked fill in the intake form on their phone
  before they arrive, when today they ignore the PDF sent by email?
- Will the owner of a small PT clinic that already pays for a records system with booking and reminders in
  it pay a monthly subscription for this as well, and at what price do they stop listening?

The riskiest assumptions in section 9 of `requirements/main_prd.md` are the first candidates.

Experiments do not need an approved plan. They need a question.

## Step 1: Write the question before anything else

One question per experiment. Write down:

- **The question**, in one sentence that could be answered.
- **The decision it feeds.** What will we do differently depending on the answer? If nothing would change,
  do not run it.
- **The rule, decided now:** what result means "yes" and what means "no". Deciding this before you look
  stops you from talking yourself into the answer you wanted.
- **The time limit.** Most experiments here should take an hour to a day. If it is going to take longer,
  the question is too big; split it.

Check `experiments/` and `research/` first. If the question has been answered, use the answer, or say what
has changed that makes it worth asking again.

## Step 2: Pick the cheapest method that would settle it

In rising order of cost:

1. **Desk research.** Read the documentation, the regulation, the price page, the competitor's product.
   Use primary sources and note the date. This settles more than people expect. Say whether you read the
   page itself or a summary of it.
2. **Ask a specialist agent** a specific question. For how a front desk works, ask Priya first: they did
   the job for nine years.
3. **A mock-up.** A clickable design under `design/` answers "can a person follow this?" without any
   working code.
4. **A spike.** The smallest piece of real code that answers the question, run locally against stand-ins.
5. **A test with real people**: a conversation with a clinic owner or a front-desk manager, a page
   describing something not built yet, a manual version of the service for a handful of clinics. Priya
   runs these; you prepare them and help read the results.

Say which you chose and why it is enough.

## Step 3: Run it

- **Experiment code is disposable.** It lives in `experiments/<name>/`, it can be rough, and it never
  moves into `code/`. What graduates is the finding; the real implementation is written fresh from
  a plan.
- **Hard limits:** no real customers' data, no production systems, nothing that costs money, and no
  message to a real person, unless Priya has said yes to that specific thing. On this project, in
  addition, and with no exceptions an experiment can grant itself:
  - no real patient's information, in any form: not a name, a phone number, a form, a screenshot of a
    schedule or a "scrubbed" export from a clinic. Made-up patients only. (agreed at set-up, 2026-12-06)
  - no text or email to a phone number or address that could belong to a real person. A test with real
    patients at a real clinic is not an experiment; it needs a signed business associate agreement, the
    AWS agreement in place and a plan.
  - nothing typed or pasted into an AI tool, a form builder or any outside service that describes a real
    patient. (agreed at set-up, 2026-12-06)
  - no signing in to a clinic's records system or an insurer's website.

  No secrets in the write-up or in any saved output.
- Record commands and their output as you go, not from memory afterwards.
- Bring in the specialist who would know what a good result looks like.
- Stop at the time limit. "We could not find out in a day" is a result; write it up and decide what next.

## Step 4: Write it up

**Research** goes in `research/<YYYY-MM-DD>-<topic>.md`. **An experiment** gets a folder,
`experiments/<kebab-name>/`, with a `README.md`. Both use the same headings:

```markdown
# <the question, as the title>

**Date:** … **Status:** Running / Done **Feeds:** <the decision, requirement ID or plan it informs>

## In plain words
Three or four lines for Priya: what we wanted to know, what we found, what we recommend.

## Question
The question, the decision it feeds, and the rule that was set before running.

## What was tried
What was done, in enough detail that someone could repeat it. For research: what was read, with links and
the date read.

## What was found
The evidence: output, measurements, quotes, screenshots. Then what it means. Keep what was observed
separate from what you conclude. Say what was not tested.

## Decision
The answer to the question under the rule, and the recommendation. If the result was unclear, say so.

## What it changes
The requirement, plan or architecture decision this affects, and any follow-up question it raised.
```

A result that says "no" or "this does not work" is as valuable as a "yes". Write it up the same way; it is
what stops the team from trying the same thing again in three months.

When you write up a conversation with a clinic, leave out anything that identifies a patient, and name the
clinic or the person only if they agreed to it.

## Step 5: Feed it forward

- Add a row to the index table in `experiments/README.md` or `research/README.md`.
- Update whatever the finding changes: have `product-manager` close or reword the open question in
  `requirements/main_prd.md`, add the experiment to the `Evidence:` line of the plan it supports, or record
  the decision in `requirements/architecture.md`.
- If the finding raised a question only a licensed professional can answer (a lawyer, an accountant, an
  auditor), write the question down in the write-up, worded so it could be sent as it is.
- Tell Priya the answer in plain words, and what you recommend doing next.
