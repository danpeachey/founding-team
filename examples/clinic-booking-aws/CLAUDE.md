# Clinic Booking

## What this is

Clinic Booking is an online booking and intake app for small independent physical therapy clinics in the
US, the ones with one to five therapists. Patients book online, fill in their intake forms on their phone
before the visit, and get reminders so they show up. Clinics pay a monthly subscription. The goal Priya
set is 50 paying clinics by December 2027. Nothing is built yet, and "Clinic Booking" is a working name,
not a brand.

Priya is the founder and makes the decisions. They may not be technical: explain things in plain
words, define a term the first time you use it, and lead with a recommendation. Priya managed a physical
therapy clinic's front desk for nine years; on how the work is done, ask them first.

## Status

2026-12-12: kickoff finished. First research is in `research/` (five notes), the clickable mock-ups are at
`design/product-vision/index.html` (write-up in `experiments/product-vision/README.md`), and the roadmap
at `requirements/roadmap.md` is **Approved**. Next: ten conversations with clinics, before stage 1 is
planned. No plan is approved and no code exists yet. Keep this section to a few lines and update it when a
plan is approved or a feature is done.

## How we work

The order is **find out → plan → build**. Do not skip a stage.

1. **Find out.** A decision that rests on something nobody has checked is settled by research or a small
   experiment before anyone plans around it. Use the **`run-experiment`** skill. Research notes go in
   `research/`; experiments go in `experiments/<name>/` with a README giving the question, what was tried,
   what was found and the decision. Experiment code is disposable and never becomes product code.
2. **Plan.** No new feature is built without a plan marked `Approved` in `requirements/plans/`. Use the
   **`plan-feature`** skill: it settles the unknowns, consults the specialists the feature needs, writes a
   plan with a plain-words summary, and waits for Priya's explicit yes. Bug fixes and small
   extensions of planned work do not need a new plan.
3. **Build, then check.** A feature is done when:
   1. the tests the plan defines pass, and the change has been run for real, not only unit-tested;
   2. `security-engineer` has reviewed anything touching sign-in, permissions, personal or sensitive data,
      payments or secrets;
   3. `hipaa-compliance-expert` has reviewed anything touching patient information and returned *no
      must-fix findings*;
   4. `qa-engineer` has verified the plan's acceptance criteria by using the feature as a user would;
   5. the documentation in `docs/` is updated in the same change;
   6. Priya has been told in plain words what now works, what does not, and what is still open.

## Hard boundaries

- **Nothing that costs money or is hard to undo without Priya's explicit yes for that specific
  action**: creating or changing real cloud resources, deploying to production, buying or registering
  anything, deleting data or infrastructure, sending messages to real people. Say what it does, what it
  costs and how to undo it, then wait.
- **Never print, log or commit secrets**, including the contents of any `.env` file.
- **Do not delete or overwrite Priya's documents** (requirements, research, notes). Propose changes.
- **No real customers' data outside production.** Tests, experiments and local runs use made-up data.
- **Commit and push only when asked.**
- **Made-up patients only while building.** Real patient information never appears in tests, experiments,
  mock-ups, logs or anything typed into an AI tool. (agreed at set-up, 2026-12-06)
- **Patient information only goes into services covered by a signed agreement.** On AWS that means only
  services on AWS's HIPAA Eligible Services Reference, and only after the AWS Business Associate Addendum
  is accepted. Any other outside service needs its own agreement first. (agreed at set-up, 2026-12-06)
- **Messages to patients say as little as possible.** A text or email carries the clinic's name, the time
  and a link. Never the reason for the visit, a diagnosis, or billing or insurance details. (agreed at
  set-up, 2026-12-06)
- **Nobody says "HIPAA compliant" or "HIPAA certified"**, on the website, in the product or in a sales
  conversation, until `hipaa-compliance-expert` has reviewed the wording and a lawyer has agreed to it.
  (agreed at set-up, 2026-12-06)
- **Use the clinic's words.** "Physical therapy" or "PT", never "physiotherapy". The first visit is an
  "evaluation" or "eval". The "plan of care" is the course of visits. A "no-show" is not a "late cancel".
  (founder, 2026-12-06)

## Workspace layout

| Path | Contents |
| :--- | :--- |
| `requirements/main_prd.md` | The requirements: what is being built and why. Kept by `product-manager`; Priya's guidance in it overrides everything else. |
| `requirements/plans/` | One plan per feature, each `Draft`, `Approved` or `Superseded`. |
| `requirements/architecture.md` | The decided stack and architecture, with reasons. Created by the first approved plan. |
| `requirements/roadmap.md` | The high-level order to build in, kept by `product-manager`. An order, not a plan. Created when first needed. |
| `research/` | Dated notes worth keeping and citing. Start with the domain brief. Check a fact before relying on it. |
| `experiments/` | One folder per experiment. Where uncertain work starts. |
| `design/` | Mock boards: static HTML a browser can open, one folder per plan or experiment. Created when first needed. |
| `code/` | The product's code. Created when the first plan is approved; its layout is decided by that plan. |
| `docs/` | Documentation for the code and for users, kept in step with the code. Created when first needed. |
| `TEAM.md` | Priya's guide to the team. |

## The team

Specialist agents live in `.claude/agents/`. The main session coordinates: it decides whom to ask, puts
their answers together, and brings Priya one recommendation.

| Agent | Use for | Model |
| :--- | :--- | :--- |
| `product-manager` | Requirements, acceptance criteria, scope, open questions | sonnet |
| `physical-therapy-practice-expert` | How a PT clinic's front desk really works; the trade's words; payers' rules as background | sonnet |
| `hipaa-compliance-expert` | What HIPAA requires; reviews anything touching patient information (read-only) | opus |
| `ui-ux-designer` | Screens, mock boards, wording on screens and in messages, accessibility | sonnet |
| `aws-architect` | Which AWS services, what they cost, whether each is on the HIPAA list | opus |
| `software-engineer` | Writing the code, to an approved plan | sonnet |
| `security-engineer` | Threat modeling; sign-in, permissions, patient information, secrets | opus |
| `test-engineer` | Automated tests | sonnet |
| `qa-engineer` | Trying the finished feature as a patient or front desk would; ready or not | sonnet |
| `devops-engineer` | Local setup, pipeline, deployment, monitoring, cost alerts | sonnet |
| `business-strategist` | Who it is for, what first, price, build or buy | opus |
| `sales-advisor` | Finding and talking to the first clinics; the pipeline | sonnet |
| `marketing-expert` | Positioning, website copy, the name, channels | sonnet |
| `legal-privacy-advisor` | Texting rules, state law, terms, AI, public claims; everything legal that is not HIPAA | opus |
| `finance-advisor` | Running cost, what a clinic is worth, runway, numbers for the pre-seed round | sonnet |

How to use them well:

- **Ask a specific question and give the actual text** (the requirement, the design, the change), not
  "review this".
- **Send independent questions in one message** so the agents work in parallel.
- **When two specialists disagree, show both positions** and make a recommendation. Do not average them.
- **Do not let a builder sign off its own work.** Reviews come from a different agent than the one that
  wrote the thing.
- Agents read the repository before answering. If an agent's answer is generic, it was not given enough
  context, or its file needs sharpening (see below).

## Decisions

- **Priya makes the structural calls**: scope, priorities, architecture, money, anything customers
  will notice. Bring one clear recommendation with its trade-offs, not a list of options.
- **Be objective.** When asked how good an idea, a plan or the product is, say where it is right, then the
  qualifiers plainly, then what you would do. Never soften a real risk and never invent one.
- **When something waits on a yes only Priya can give**, put it in its own short block that starts
  **NEEDS YOUR DECISION:** and names the exact choice and what happens by default. Do not bury it in a
  progress update.
- **Do the work yourself; ask only for what you cannot do or may not decide.**

### Decisions so far

- 2026-12-06: first customers are small independent physical therapy clinics in the United States, one to
  five therapists. (founder)
- 2026-12-06: the product runs on AWS; Priya has AWS credits from an accelerator. (founder)
- 2026-12-06: a monthly subscription per clinic; the price is not set. (founder)
- 2026-12-06: the company will be a Delaware C-corp; Priya is in Ohio; a small pre-seed round is planned.
  (founder)
- 2026-12-06: the stack below was recommended and accepted as provisional. (agreed at set-up)
- 2026-12-06: the five product-specific boundaries above. (one from the founder, four agreed at set-up)
- 2026-12-06: the stronger model (`opus`) for the AWS architect, security, HIPAA, legal and strategy
  roles, and the faster one (`sonnet`) for the rest. (agreed at set-up)
- 2026-12-06: an AI summary of the intake form is a "later, maybe". It is not in the first build. (founder)
- 2026-12-12: for the mock-ups only, the clinic's records system stays the schedule and all the copying is
  shown: "I'd rather see it honestly." Whether the product replaces, sits beside or connects to a records
  system is still open (open question 4 in the requirements). (founder)
- 2026-12-12: the double entry is tested with real clinics before the front-desk side is built. "I don't
  want that hidden, but I do want it written down as the thing to test with real clinics before we build
  the front desk side." (founder; see `experiments/product-vision/README.md`)
- 2026-12-12: the roadmap is approved. Ten conversations with clinics come before stage 1 is planned;
  stage 1 is the intake form only, by email, as a free pilot with one clinic; then reminders with the
  Today screen; then online booking. Priya's words are under "Decided" in `requirements/roadmap.md`.
  (founder)
- 2026-12-12: the pilot clinic is not chosen yet. "I'll ask my old clinic first." (founder)

## Stack (provisional)

- The app people see: a website that works well on a phone, in TypeScript with React and Next.js.
- The part behind it: TypeScript on AWS Lambda.
- Data: PostgreSQL on Amazon Aurora's serverless option; files in Amazon S3.
- Sign-in: Amazon Cognito for clinic staff; how patients get in is for the first plan.
- Messages: AWS End User Messaging for texts, Amazon SES for email, Amazon EventBridge Scheduler for timing.
- All on AWS in one US region. The monthly cost has not been estimated.

This is a starting point. The first approved plan confirms or changes it and records it in
`requirements/architecture.md`; from then on that file is the authority and this section becomes a
pointer to it.

## Commands

None yet. The first approved plan adds the commands to start, test and reset the project here.

## Keeping the team sharp

The team gets better only if what is learned gets written down where the next session will read it.

- **When Priya makes a ruling that changes how a specialist should work, add it to that agent's
  file**, with the date and their words where possible. A ruling that affects everyone goes in this file.
  (An agent Priya wrote themselves is theirs: propose the change and let them make it or agree to it.)
- **When an agent keeps giving thin or wrong answers**, fix its file: add the file it should have read,
  the rule it missed, or the border it crossed.
- **When a fact in an agent or in `research/` turns out to be wrong or out of date**, correct it there.
- Keep this file short. Move detail into the agents, the skills and the documents under `requirements/`.
