---
name: plan-feature
description: "Plan a feature for PrepLedger before any code is written. Load this whenever asked to implement, build, start or work on a new feature, epic or story and no current Approved plan for it exists in requirements/plans/. It first settles what is unknown with research and small experiments, then consults the specialists the feature touches (product-manager, restaurant-kitchen-expert, allergen-information-expert, ui-ux-designer, gcp-architect, security-engineer, devops-engineer, business-strategist, test-engineer, qa-engineer), writes a plan document a non-technical founder can read, and requires the founder's explicit go-ahead before implementation starts."
---

# Plan before you build

This is the gate between "there is an idea" and "there is code". Skipping it is how a reasonable-sounding
feature becomes a rebuild three weeks later, because nobody checked it against how a kitchen's day really
runs (the price arrives days after the food), what the allergen rules require a matrix to show, or what it
adds to a monthly bill Tom is paying personally, first.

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
  enough to start. At set-up every requirement's acceptance criterion read "to be defined"; a feature whose
  criterion still says that is not ready to plan until `product-manager` and Tom have written it.
- What Tom said when asking for it. Their words override your reading of the document.
- Tom's six rules in section 1 of the requirements. A plan that breaks one is not a plan.
- `requirements/architecture.md`, once it exists, and any approved plan this one builds on.
- `requirements/roadmap.md`, once it exists: which stage this feature belongs to, and what that stage says
  must be found out first. If the feature jumps ahead of the roadmap, say so; Tom decides.

A request like "flag a dish when a price rise has wrecked it" is not fully specified as written: wrecked
against what target, set by whom, flagged where? Pinning it down is what this step is for.

## Step 3: Find the unknowns, and settle them cheaply first

**This step is why the skill exists.** Before designing anything, list every decision this plan will
depend on, and for each one ask: *how do we know?*

| The plan depends on… | What we believe | How we know | Settle it by |
| :--- | :--- | :--- | :--- |
| … | … | an experiment (link) / research (link) / the founder said so / **we are guessing** | … |

Look in `experiments/` and `research/` first; the answer may already be there. Research is dated, so check
that a fact you are about to rely on is still true. This matters more than usual here: the regulator's
allergen guidance carried a notice on 2026-12-06 that it "will change".

For each row marked "we are guessing", choose the cheapest way to stop guessing:

1. **Look it up** (minutes to an hour): read the documentation, the regulator's page, the competitor's
   page. Write what you found in `research/` with the source and the date.
2. **Ask a specialist** (minutes): a specific question to the agent who would know.
3. **Run an experiment** (an hour to a day): build the smallest thing that answers the question, with the
   `run-experiment` skill. Use this when the answer depends on how something behaves and not on what a
   document says: does this service read a real supplier invoice, is it fast enough on a tablet, can a chef
   follow this screen, will an owner pay.
4. **Ask Tom**, when it is a preference or a business choice that only they can make, or a question about
   how a kitchen works. Tom has been a chef for fifteen years; for "does anyone do it this way in
   practice?" they are usually the cheapest and best source on the team.
5. **Accept it as a named risk**, when being wrong would be cheap to fix later. Write it in the plan's open
   questions.

Unknowns are not only technical. "Will owners pay for this?", "does a chef really do it this way?" and "is
this what the rule says?" are unknowns, and a conversation, a mock-up or an hour of reading often settles
them for less than the build would cost.

**If any unknown could change the shape of the plan, and not only its details, stop here.** Tell
Tom in plain words what is not known, why it matters, and the research or experiment you
recommend, with how long it should take. Run it once they agree, then come back to this step. Do not write
a full plan around a guess and call the guess an assumption.

If there are no open unknowns, say so in one line with the reason, and carry on. A small feature on
well-trodden ground should pass through this step in a minute.

## Step 4: Decide which specialists this feature needs

Not every feature needs every agent. Ask, for this feature:

| Agent | Consult when… |
| :--- | :--- |
| `product-manager` | Always. Pin down exact scope, acceptance criteria and priority first. A vague requirement is a planning defect, not a detail to sort out while building. |
| `restaurant-kitchen-expert` | The feature encodes any part of how a kitchen orders, receives, pays for, preps or costs its food, or puts a kitchen word on a screen (most do). Confirm it is how the job is done on a normal bad day, not accounting software in chef's whites. |
| `allergen-information-expert` | The feature touches an ingredient's allergens, a recipe or sub-recipe that feeds the matrix, the matrix itself on screen or on paper, a label, anything a restaurant's customer might read, or any wording PrepLedger uses about allergens. Also when a supplier's product is added, changed or substituted. |
| `ui-ux-designer` | The feature has anything a person sees or touches, including a printout. Do not plan it blind to where it sits in the navigation, its key screens, and its empty, loading and error states. |
| `gcp-architect` | The feature needs something new in the infrastructure (a new service, data store, background job or external integration) and does not fit what is already there. Always for the first plan, which settles the stack. |
| `security-engineer` | The feature touches sign-in, who in a restaurant may see or change what, anything that separates one restaurant's data from another's, supplier prices and invoices, uploaded files, payment, or an export or printout of a restaurant's data. |
| `devops-engineer` | The feature changes how the product is run locally, tested, deployed or monitored, or adds a running cost. |
| `business-strategist` | The feature involves a judgement call: who it is for, whether it is worth building now, what the smallest useful version is, anything touching price or plans, a build-versus-buy choice, or a running cost that grows with each restaurant. |
| `test-engineer` + `qa-engineer` | Always. Define what "done" and "tested" mean before code exists. |

**Ask a specific question, with the actual requirement text**, not "review this". For example:

- To `restaurant-kitchen-expert`: "COST-01 says 'A supplier price can be updated when an invoice comes in.'
  The draft design has the chef pick the supplier, then type the new pack price against each product on
  the invoice. On the morning an invoice arrives, who actually has it in their hand, how many lines does it
  have, and what on it would not match the products in the recipes?"
- To `gcp-architect`: "ALG-01 needs the allergen matrix kept up to date from recipes and their ingredients,
  including through sub-recipes. With the provisional Firestore data store, where is the matrix worked
  out, what does it cost in reads for a restaurant with 80 dishes each time one ingredient changes, and
  would Cloud SQL change the answer? Give the monthly cost at 10 and at 200 restaurants."

Send independent consults in one message so they run in parallel. Give each agent the requirement, the
relevant findings from step 3, and the question.

**When specialists disagree**, do not smooth it over. The plan states each position, your recommendation
and why, and lists it under "Decisions for you" if it is Tom's to make. The disagreement to expect here is
between "show something useful from partial data" and "never show an incomplete matrix as complete";
for allergens the second wins (agreed at set-up, 2026-12-06).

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
Each decision Tom needs to make before this can be built: the question, the options, what each
costs, and the recommendation. "None" if there are none.

## Scope
What is being built, stated precisely. Resolve ambiguity in the requirement here. Say what is out.

## Acceptance criteria
Concrete and testable. Copy from the requirements and sharpen; never leave them vaguer than you found them.
For anything that calculates a cost or a GP, include a worked example with numbers.

## Evidence and unknowns
The table from step 3, as it stands now: each thing the plan depends on, and how we know.

## Kitchen workflow notes
What the kitchen specialist said that shaped the design: what is true to practice, what is not, what was
missing. Or "n/a" with the reason. (restaurant-kitchen-expert)

## Allergen rules
What the feature must do or must not claim under the UK allergen information rules, with the passages
cited and the date they were read, and whether a professional needs to confirm. Not legal advice. Or "not
in scope of these rules", with the reason. (allergen-information-expert)

## Design and user experience
Where it sits in the navigation, the key screens, the empty, loading and error states, and a link to the
mock board under design/. Or "nothing a person sees". (ui-ux-designer)

## Architecture and data
Components, data, background work, external services. For each external service: the project's interface
to it, its local stand-in, and the cost. Or "fits what exists; nothing new". (gcp-architect)

## Security
What is sensitive here, how it could be abused, the controls required. Or "no security-sensitive surface",
with the reason. (security-engineer)

## Business view
Is it worth building now, for whom, the smallest version that would tell us if we are right, and what it
costs to run, as a share of about £30 a restaurant a month. (business-strategist)

## Running it
Changes to local setup, pipeline, deployment and monitoring, and the monthly cost in pounds. Or "no
change". (devops-engineer)

## Test plan
What gets automated tests and at which level, what QA checks by hand, what is not tested and why.
(test-engineer + qa-engineer)

## Open questions
Anything unresolved, including risks accepted in step 3 and follow-up experiments worth running. Do not
hide these to make the plan look finished. Nobody on this team covers data protection law, contracts or
liability: a question of that kind is written here in full, marked "for a solicitor", so Tom can send it.

## Task breakdown
Concrete, ordered steps, each small enough to build and check on its own. Mark the first step that
produces something Tom can see.
```

The first approved plan on a project also settles the stack, the layout of `code/`, the local setup
and the commands, and records them in `requirements/architecture.md` and the Commands section of
`CLAUDE.md`.

## Step 6: Get an explicit yes before building

Present the plan to Tom: the "In plain words" section, the "Decisions for you", the open
questions, and a link to the full document. Use plan mode if it is available.

Wait for a clear yes. A question is not a yes. When they approve, mark the plan `Approved` with the date.
Nothing is implemented against a plan that is still `Draft`.

## Step 7: Build to the plan, and keep the plan true

- `software-engineer` builds from the task breakdown. The definition of done is in `CLAUDE.md`.
- If building shows the plan was wrong about something that matters, **update the plan document** and tell
  Tom what changed and why. Do not quietly build something different. A plan that has drifted from
  reality is worse than no plan.
- If building turns up a new unknown, treat it the way step 3 does: settle it cheaply, write it down, then
  carry on.
