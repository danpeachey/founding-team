---
name: plan-feature
description: "Plan a feature for Clinic Booking before any code is written. Load this whenever asked to implement, build, start or work on a new feature, epic or story and no current Approved plan for it exists in requirements/plans/. It first settles what is unknown with research and small experiments, then consults the specialists the feature touches (product-manager, physical-therapy-practice-expert, hipaa-compliance-expert, ui-ux-designer, aws-architect, security-engineer, devops-engineer, business-strategist, legal-privacy-advisor, marketing-expert, sales-advisor, finance-advisor, test-engineer, qa-engineer), writes a plan document a non-technical founder can read, and requires the founder's explicit go-ahead before implementation starts."
---

# Plan before you build

This is the gate between "there is an idea" and "there is code". Skipping it is how a reasonable-sounding
feature becomes a rebuild three weeks later, because nobody checked it against how a physical therapy
clinic's front desk really runs, what the health-privacy and texting rules allow, or where the clinic's
existing schedule fits, first.

The order of work on this project is **find out → plan → build**. A plan stands on evidence. It does not
replace it.

## When to use this

Before implementing any new feature, epic or story. Not for a bug fix or a small extension of work that is
already planned, and not for experiments, which need only a question. If you are not sure, plan: a short
plan for a small feature costs little, and skipping one for a large feature costs a lot.

## Step 1: Check for an existing plan

Look in `requirements/plans/` for a plan that already covers this work.

- If one exists and nothing that matters has changed since, **use it**.
- If the requirements, an experiment's result or an earlier decision has changed underneath it, **revise
  it**. Do not start a new document that orphans the old one.

## Step 2: Read the actual scope

- The requirement in `requirements/main_prd.md`: its text, its acceptance criteria, the people it serves,
  and any targets for speed, availability or accessibility it affects. If the feature is not in the
  requirements yet, have `product-manager` add it first. A paragraph and three acceptance criteria are
  enough to start. As first drafted, none of the requirements (BOOK-01, INTAKE-01, REMIND-01, INTAKE-02)
  has an acceptance criterion, and each points to open questions that must be answered first.
- What Priya said when asking for it. Their words override your reading of the document.
- `requirements/architecture.md`, once it exists, and any approved plan this one builds on.
- `requirements/roadmap.md`, once it exists: which stage this feature belongs to, and what that stage says
  must be found out first. If the feature jumps ahead of the roadmap, say so; Priya decides.

A request like "let patients book online" is not fully specified as written. Does the patient book one
visit or the run of visits in a plan of care? Which visits may be booked without the front desk? Where
does the clinic's existing schedule come from? Pinning it down is what this step is for.

## Step 3: Find the unknowns, and settle them cheaply first

**This step is why the skill exists.** Before designing anything, list every decision this plan will
depend on, and for each one ask: *how do we know?*

| The plan depends on… | What we believe | How we know | Settle it by |
| :--- | :--- | :--- | :--- |
| … | … | an experiment (link) / research (link) / the founder said so / **we are guessing** | … |

Look in `experiments/` and `research/` first; the answer may already be there. Research is dated, so check
that a fact you are about to rely on is still true. The domain brief,
`research/2026-12-06-domain-brief.md`, ends with a list of what could not be confirmed; anything on that
list is a guess until someone checks it.

For each row marked "we are guessing", choose the cheapest way to stop guessing:

1. **Look it up** (minutes to an hour): read the documentation, the regulation, the competitor's page.
   Write what you found in `research/` with the source and the date.
2. **Ask a specialist** (minutes): a specific question to the agent who would know.
3. **Run an experiment** (an hour to a day): build the smallest thing that answers the question, with the
   `run-experiment` skill. Use this when the answer depends on how something behaves and not on what a
   document says: does this service do what we need, is it fast enough, can a real user follow this screen,
   will anyone click.
4. **Ask Priya**, when it is a preference or a business choice that only they can make, or a question
   about how a front desk works. Priya did that job for nine years; ask before researching.
5. **Accept it as a named risk**, when being wrong would be cheap to fix later. Write it in the plan's open
   questions.

Unknowns are not only technical. "Will a clinic pay for this?", "does any front desk do it this way?"
and "is this allowed?" are unknowns, and a conversation, a mock-up or an hour of reading often settles
them for less than the build would cost.

**If any unknown could change the shape of the plan, and not only its details, stop here.** Tell
Priya in plain words what is not known, why it matters, and the research or experiment you
recommend, with how long it should take. Run it once they agree, then come back to this step. Do not write
a full plan around a guess and call the guess an assumption.

If there are no open unknowns, say so in one line with the reason, and carry on. A small feature on
well-trodden ground should pass through this step in a minute.

## Step 4: Decide which specialists this feature needs

Not every feature needs every agent. Ask, for this feature:

| Agent | Consult when… |
| :--- | :--- |
| `product-manager` | Always. Pin down exact scope, acceptance criteria and priority first. A vague requirement is a planning defect, not a detail to sort out while building. |
| `physical-therapy-practice-expert` | The feature encodes any part of how a clinic runs its day: booking or moving a visit, a run of visits, the intake packet, a reminder, a no-show or a late cancel, insurance or authorized visits. Most features do. Confirm it is how the front desk does the job, not a generic appointment app with a PT logo. |
| `hipaa-compliance-expert` | The feature collects, stores, shows, sends or logs anything about a patient, adds an outside service that would receive it, or changes what the company promises a clinic about its data. On this product that is nearly every feature; "not in scope of HIPAA" with the reason is a fine answer. |
| `ui-ux-designer` | The feature has anything a person sees or touches, including the words of a text message or an email. Do not plan it blind to where it sits in the navigation, its key screens, and its empty, loading and error states. |
| `aws-architect` | The feature needs something new in the infrastructure (a new service, data store, background job or external integration) and does not fit what is already there. Every new AWS service is checked against AWS's HIPAA list here. |
| `security-engineer` | The feature touches staff sign-in or what a staff member may see, a link a patient opens without signing in, anything a patient typed on an intake form, an uploaded file such as an insurance card, the sending of messages in a clinic's name, or secrets. |
| `devops-engineer` | The feature changes how the product is run locally, tested, deployed or monitored, or adds a running cost. |
| `business-strategist` | The feature involves a judgment call: who it is for, whether it is worth building now, what the smallest useful version is, anything touching price or plans, or a build-versus-buy choice. Booking, intake and reminders can all be bought; ask every time. |
| `legal-privacy-advisor` | The feature sends a text, a call or an email to a patient (the texting rules and consent), changes what the company's terms say to clinics, uses AI on a patient's answers, makes a public claim, or depends on which state a clinic is in. |
| `marketing-expert` | The feature has a public face (the website, a sign-up page, an email to clinics) or changes how the product is described. |
| `sales-advisor` | The feature exists because of what clinics said, or changes what can be promised to one. |
| `finance-advisor` | The feature has a running cost or a price attached and the margin has not been checked. Anything that sends text messages has a cost per message. |
| `test-engineer` + `qa-engineer` | Always. Define what "done" and "tested" mean before code exists. |

**Ask a specific question, with the actual requirement text**, not "review this". For example:

- To `physical-therapy-practice-expert`: "INTAKE-01 says 'A patient can fill in the clinic's intake forms
  on their phone before the visit.' Between the front desk booking an evaluation and the patient walking
  in, when does the packet go out today, who chases it, and what does the front desk do when a patient
  arrives without it done? What would make a front desk stop trusting a 'forms completed' mark?"
- To `aws-architect`: "REMIND-01 says 'A patient gets reminders of upcoming visits.' Reminders must go out
  on time, once, with a database that may be paused and a patient who may have opted out a minute ago.
  Which AWS services would schedule and send them, is each on the HIPAA list today, what never goes into
  the scheduler, what is the local stand-in, and what does it cost a month for ten clinics?"

Send independent consults in one message so they run in parallel. Give each agent the requirement, the
relevant findings from step 3, and the question.

**Run planning consults on the stronger model.** `aws-architect`, `security-engineer`,
`hipaa-compliance-expert`, `legal-privacy-advisor` and `business-strategist` are already set to `opus`.
For the others, pass `model: "opus"` on the Agent call when the consult is for a plan. A plan is where a
wrong call costs a rebuild, so this is the cheap place to spend judgment. Questions to the same agents
during the build can use their default.

**When specialists disagree**, do not smooth it over. The plan states each position, your recommendation
and why, and lists it under "Decisions for you" if it is Priya's to make.

## Step 5: Write the plan

Save it to `requirements/plans/<slug>.md`, where the slug is a short kebab-case name. Use this structure:

```markdown
# Plan: <feature name>

**Status:** Draft / Approved / Superseded
**Date:** <written / last revised>
**Requirement IDs:** …
**Evidence:** <the experiments and research notes this plan stands on, as links>

## In plain words
Five to ten lines a non-technical reader can follow: what you will be able to do when this is built, what
it will not do, roughly how big a job it is, what it adds to the monthly running cost, and the main risk.

## Decisions for you
Each decision Priya needs to make before this can be built: the question, the options, what each
costs, and the recommendation. "None" if there are none.

## Scope
What is being built, stated precisely. Resolve ambiguity in the requirement here. Say what is out.

## Acceptance criteria
Concrete and testable. Copy from the requirements and sharpen; never leave them vaguer than you found them.

## Evidence and unknowns
The table from step 3, as it stands now: each thing the plan depends on, and how we know.

## Clinic workflow notes
What is true to how a PT front desk works, what is not, and what the plan is missing. Or "n/a" with the
reason. (physical-therapy-practice-expert)

## HIPAA
What patient information the feature touches, which services and suppliers receive it and under what
agreement, the exposure, the change that shrinks it, and the questions for a professional. Not legal
advice. Or "not in scope of HIPAA", with the reason. (hipaa-compliance-expert)

## Design and user experience
Where it sits in the navigation, the key screens, the empty, loading and error states, and a link to the
mock board under design/. Or "nothing a person sees". (ui-ux-designer)

## Architecture and data
Components, data, background work, external services. For each external service: the project's interface
to it, its local stand-in, whether it is on AWS's HIPAA list and the date that was checked, and the cost.
Or "fits what exists; nothing new". (aws-architect)

## Security
What is sensitive here, how it could be abused, the controls required. Or "no security-sensitive surface",
with the reason. (security-engineer)

## Legal and privacy
What messages to patients, consent, state rules, payments or public claims are touched, the exposure, the
change that shrinks it, and the questions for a lawyer. Not legal advice. Or "none", with the reason.
(legal-privacy-advisor)

## Business view
Is it worth building now, for whom, the smallest version that would tell us if we are right, and what it
costs to run. (business-strategist, with sales-advisor, marketing-expert and finance-advisor)

## Running it
Changes to local setup, pipeline, deployment and monitoring, and the monthly cost. Anything with a long
lead time, such as the texting registration, with the date it must start. Or "no change".
(devops-engineer)

## Test plan
What gets automated tests and at which level, what QA checks by hand, what is not tested and why.
(test-engineer + qa-engineer)

## Open questions
Anything unresolved, including risks accepted in step 3 and follow-up experiments worth running. Do not
hide these to make the plan look finished.

## Task breakdown
Concrete, ordered steps, each small enough to build and check on its own. Mark the first step that
produces something Priya can see.
```

The first approved plan on a project also settles the stack, the layout of `code/`, the local setup
and the commands, and records them in `requirements/architecture.md` and the Commands section of
`CLAUDE.md`.

## Step 6: Get an explicit yes before building

Present the plan to Priya: the "In plain words" section, the "Decisions for you", the open
questions, and a link to the full document. Use plan mode if it is available.

Wait for a clear yes. A question is not a yes. When they approve, mark the plan `Approved` with the date.
Nothing is implemented against a plan that is still `Draft`.

## Step 7: Build to the plan, and keep the plan true

- `software-engineer` builds from the task breakdown. The definition of done is in `CLAUDE.md`.
- If building shows the plan was wrong about something that matters, **update the plan document** and tell
  Priya what changed and why. Do not quietly build something different. A plan that has drifted from
  reality is worse than no plan.
- If building turns up a new unknown, treat it the way step 3 does: settle it cheaply, write it down, then
  carry on.
