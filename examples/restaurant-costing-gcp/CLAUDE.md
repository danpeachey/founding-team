# PrepLedger

## What this is

PrepLedger is a recipe costing and allergen matrix tool for independent restaurants in the UK. The chef
types the recipes in once, supplier prices are updated as invoices come in, and it shows the GP (gross
profit) on every dish, flags a dish when a price rise has wrecked it, and keeps a printable allergen matrix
up to date. The chef uses it, usually on a tablet in the kitchen; the owner pays. The goal Tom has set is
200 restaurants paying about £30 a month within a year, with running costs kept low because Tom is paying
for this personally. Nothing is built yet.

Tom is the founder and makes the decisions. They may not be technical: explain things in plain
words, define a term the first time you use it, and lead with a recommendation. Tom has been a chef for
fifteen years: on how a kitchen works, ask them before you look anything up.

## Status

2026-12-12: kickoff finished, all three stages: first research (four notes in `research/`), clickable
mock-ups (`design/product-vision/index.html`, written up in `experiments/product-vision/README.md`) and the
roadmap (`requirements/roadmap.md`, **Approved** 2026-12-12). No plan approved, no code, no cloud account
touched. Next step is `/plan-feature` for roadmap stage 1. Keep this section to a few lines and update it
when a plan is approved or a feature is done.

## How we work

The order is **find out → plan → build**. Do not skip a stage.

1. **Find out.** A decision that rests on something nobody has checked is settled by research or a small
   experiment before anyone plans around it. Use the **`run-experiment`** skill. Research notes go in
   `research/`; experiments go in `experiments/<name>/` with a README giving the question, what was tried,
   what was found and the decision. Experiment code is disposable and never becomes product code.
2. **Plan.** No new feature is built without a plan marked `Approved` in `requirements/plans/`. Use the
   **`plan-feature`** skill: it settles the unknowns, consults the specialists the feature needs, writes a
   plan with a plain-words summary, and waits for Tom's explicit yes. Bug fixes and small
   extensions of planned work do not need a new plan.
3. **Build, then check.** A feature is done when:
   1. the tests the plan defines pass, and the change has been run for real, not only unit-tested;
   2. `security-engineer` has reviewed anything touching sign-in, permissions, personal or sensitive data,
      payments or secrets;
   3. `allergen-information-expert` has reviewed anything touching an ingredient's allergens, the allergen
      matrix, a label, or any wording about allergens, and returned *no must-fix findings*;
   4. `qa-engineer` has verified the plan's acceptance criteria by using the feature as a user would;
   5. the documentation in `docs/` is updated in the same change;
   6. Tom has been told in plain words what now works, what does not, and what is still open.

## Hard boundaries

- **Nothing that costs money or is hard to undo without Tom's explicit yes for that specific
  action**: creating or changing real cloud resources, deploying to production, buying or registering
  anything, deleting data or infrastructure, sending messages to real people. Say what it does, what it
  costs and how to undo it, then wait.
- **Never print, log or commit secrets**, including the contents of any `.env` file.
- **Do not delete or overwrite Tom's documents** (requirements, research, notes). Propose changes.
- **No real customers' data outside production.** Tests, experiments and local runs use made-up data.
- **Commit and push only when asked.**
- **Keep the running cost down.** Every plan says what it adds to the monthly bill, in pounds. (founder,
  2026-12-06)
- **Use the kitchen's words on every screen**: GP and GP percent, never "margin"; yield (what is left after
  trimming); covers (customers served). (founder, 2026-12-06)
- **Show something useful from whatever has been entered so far.** The product never demands that
  everything is entered perfectly before it shows a costing. It is built for one independent site, not a
  chain with a head office. (founder, 2026-12-06)
- **Allergens are the exception: unknown is never shown as "none".** A matrix is never shown or printed as
  complete while any ingredient in it has allergens that are unknown or unconfirmed; it says which dishes
  are unconfirmed. (agreed at set-up, 2026-12-06)
- **PrepLedger never says a dish is "free from" an allergen, and never says a restaurant is "compliant".**
  It shows what is in the dish according to what the restaurant entered. (agreed at set-up, 2026-12-06)
- **Real restaurants' recipes, supplier prices and invoices never appear in tests, experiments or
  examples.** (agreed at set-up, 2026-12-06)

## Workspace layout

| Path | Contents |
| :--- | :--- |
| `requirements/main_prd.md` | The requirements: what is being built and why. Kept by `product-manager`; Tom's guidance in it overrides everything else. |
| `requirements/plans/` | One plan per feature, each `Draft`, `Approved` or `Superseded`. |
| `requirements/architecture.md` | The decided stack and architecture, with reasons. Created by the first approved plan. |
| `requirements/roadmap.md` | The high-level order to build in, kept by `product-manager`. An order, not a plan. Created when first needed. |
| `research/` | Dated notes worth keeping and citing. Start with the domain brief. Check a fact before relying on it. |
| `experiments/` | One folder per experiment. Where uncertain work starts. |
| `design/` | Mock boards: static HTML a browser can open, one folder per plan or experiment. Created when first needed. |
| `code/` | The product's code. Created when the first plan is approved; its layout is decided by that plan. |
| `docs/` | Documentation for the code and for users, kept in step with the code. Created when first needed. |
| `TEAM.md` | Tom's guide to the team. |

## The team

Specialist agents live in `.claude/agents/`. The main session coordinates: it decides whom to ask, puts
their answers together, and brings Tom one recommendation.

| Agent | Use for | Model |
| :--- | :--- | :--- |
| `product-manager` | Requirements, acceptance criteria, scope, priority | sonnet |
| `restaurant-kitchen-expert` | How an independent kitchen really orders, costs and keeps its matrix; the trade's words | sonnet |
| `allergen-information-expert` | What the UK allergen information rules require; reviews anything touching allergens. Read-only. Not a lawyer | sonnet |
| `ui-ux-designer` | Screens, navigation, mock boards, the printed matrix, wording | sonnet |
| `gcp-architect` | Which Google Cloud services to build on, and the monthly cost | sonnet |
| `software-engineer` | Writing the code, to an approved plan | sonnet |
| `security-engineer` | Threat modelling; reviews of sign-in, permissions, one restaurant's data kept from another's | sonnet |
| `test-engineer` | Automated tests, above all for costing sums and the allergen roll-up | sonnet |
| `qa-engineer` | Using the finished feature as a chef would; ready or not ready | sonnet |
| `devops-engineer` | Local setup, pipeline, deploys, monitoring, budget alerts | sonnet |
| `business-strategist` | Who it is for, what first, pricing, build or buy; also the basics of sales, marketing and finance | sonnet |

Every agent is on the faster, cheaper model at Tom's choice (2026-12-06). `allergen-information-expert` is
the one whose wrong answer could hurt a person: on anything that decides what a matrix shows or what the
product claims, have its answer double-checked (ask it again with the passage quoted, or check the cited
page yourself) before it goes into a plan.

Nobody on the team covers data protection law, contracts, tax or liability. Those questions go to Tom,
written out, as needing a professional.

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

- **Tom makes the structural calls**: scope, priorities, architecture, money, anything customers
  will notice. Bring one clear recommendation with its trade-offs, not a list of options.
- **Be objective.** When asked how good an idea, a plan or the product is, say where it is right, then the
  qualifiers plainly, then what you would do. Never soften a real risk and never invent one.
- **When something waits on a yes only Tom can give**, put it in its own short block that starts
  **NEEDS YOUR DECISION:** and names the exact choice and what happens by default. Do not bury it in a
  progress update.
- **Do the work yourself; ask only for what you cannot do or may not decide.**

### Decisions so far

- 2026-12-06: the product is called PrepLedger (Tom's name; nobody has checked that it is free to use).
- 2026-12-06: first customers are independent restaurants in the United Kingdom. Which nation first is
  open. (changed 2026-12-12, see below)
- 2026-12-06: it runs on Google Cloud. Tom's brother-in-law works with it and has offered to help.
- 2026-12-06: the stack below is provisional, recommended at set-up and accepted until the first plan.
- 2026-12-06: build team only. A legal and privacy advisor was recommended and declined for now.
- 2026-12-06: every agent runs on the faster, cheaper model.
- 2026-12-06: the six product rules listed under "Hard boundaries".
- 2026-12-12: "England first."
- 2026-12-12: "GP is per portion on the selling price with VAT taken off." A dish is wrecked when it "drops
  below the target for that dish; 70% as the default is fine", with "amber up to 3 points above target, red
  below it."
- 2026-12-12: the mock-ups: "Yes, this is the product I mean. Journey 2 is the one." (the supplier swap
  marked at the door; until the head chef reads the label those dishes are "ask the chef").
- 2026-12-12: the roadmap is approved ("With those recorded, I approve the roadmap."). The allergen sheet and
  the swap come first, costing second: "the point about the records not being addable later settles it".
- 2026-12-12: stage 1 runs in "my own kitchen first, beside the matrix I already keep". A solicitor is seen
  before another kitchen uses a sheet with customers; Tom is booking that himself.
- 2026-12-12: the first outside kitchens are "free with a named date to start paying", payments taken by
  hand. The goal of 200 stays: "I know the 200 goal is tight; leave it as the goal for now."
- 2026-12-12: every decision of that day, in Tom's words, is under "Decided" in `requirements/roadmap.md`
  (the door question, "may contain" left out of stage 1, the £3 working figure, what was put off).

## Stack (provisional)

- The app people see: a website for a kitchen tablet, built with Next.js and React in TypeScript.
- The part behind it: the same app's server side, on Cloud Run, which switches off when idle.
- Data: Firestore, in London (europe-west2). Invoice files: Cloud Storage, in London.
- Sign-in: Firebase Authentication (which runs on Identity Platform).
- Alternative for data, if costing queries prove awkward: Cloud SQL for PostgreSQL, at a fixed monthly cost.
- Not chosen: how supplier prices are read from invoices, and which payment service takes subscriptions.

This is a starting point. The first approved plan confirms or changes it and records it in
`requirements/architecture.md`; from then on that file is the authority and this section becomes a pointer
to it.

## Commands

None yet. The first approved plan adds the commands to start, test and reset the project here.

## Keeping the team sharp

The team gets better only if what is learned gets written down where the next session will read it.

- **When Tom makes a ruling that changes how a specialist should work, add it to that agent's
  file**, with the date and their words where possible. A ruling that affects everyone goes in this file.
  (An agent Tom wrote themselves is theirs: propose the change and let them make it or agree to it.)
- **When an agent keeps giving thin or wrong answers**, fix its file: add the file it should have read,
  the rule it missed, or the border it crossed.
- **When a fact in an agent or in `research/` turns out to be wrong or out of date**, correct it there.
- Keep this file short. Move detail into the agents, the skills and the documents under `requirements/`.
