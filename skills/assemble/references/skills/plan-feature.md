# Template: the plan-feature skill

**File:** `.claude/skills/plan-feature/SKILL.md`

## Fill notes

- **The consult table is the part to get right.** One row per agent on the roster that is consulted during
  planning. For each, the "Consult when…" cell must be written for *this* product: name the kinds of feature
  that trigger it, in the product's own terms ("the feature touches a patient record, an appointment or a
  message to a patient"), not "when relevant". Keep the two "Always" rows. Remove rows for agents not on the
  roster. `software-engineer` and `technical-writer` are not planning consults and have no row.
- **Example questions.** Replace the two examples under the table with two real questions for this product,
  one for a specialist and one for the architect.
- **Plan sections.** Keep the fixed sections. Add one section per specialist on the roster, named for what
  it covers (for example "Clinic workflow notes", "HIPAA and privacy"), and remove the conditional sections
  whose agent is not on the roster. Input from the sales, marketing and finance advisors goes under
  "Business view"; they do not get sections of their own.
- **Requirement IDs in examples** must be ones that exist in the requirements document you wrote.
- **The stronger-model line.** List the agents already on `opus` and those that need `model: "opus"` passed
  for a planning consult. If the founder chose "lower cost" or "follow my session", remove that paragraph.
- **Counterview rule.** Keep it only if the roster has a counterview pair, and name the two agents.
- In the frontmatter description, list the consulted agents by name.

## Template

````markdown
---
name: plan-feature
description: "Plan a feature for {{PROJECT}} before any code is written. Load this whenever asked to implement, build, start or work on a new feature, epic or story and no current Approved plan for it exists in requirements/plans/. It first settles what is unknown with research and small experiments, then consults the specialists the feature touches ([WRITE: the consulted agents, comma-separated]), writes a plan document a non-technical founder can read, and requires the founder's explicit go-ahead before implementation starts."
---

# Plan before you build

This is the gate between "there is an idea" and "there is code". Skipping it is how a reasonable-sounding
feature becomes a rebuild three weeks later, because nobody checked it against [WRITE: the two or three
things most likely to be got wrong on this product, for example "how a clinic's day really runs, the
privacy rules, or what it costs to run"] first.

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

- The requirement in `{{PRD}}`: its text, its acceptance criteria, the people it serves, and any targets
  for speed, availability or accessibility it affects. If the feature is not in the requirements yet, have
  `product-manager` add it first. A paragraph and three acceptance criteria are enough to start.
- What {{FOUNDER}} said when asking for it. Their words override your reading of the document.
- `requirements/architecture.md`, once it exists, and any approved plan this one builds on.
- `requirements/roadmap.md`, once it exists: which stage this feature belongs to, and what that stage says
  must be found out first. If the feature jumps ahead of the roadmap, say so; {{FOUNDER}} decides.

A request like "let customers book online" is not fully specified as written. Pinning it down is what
this step is for.

## Step 3: Find the unknowns, and settle them cheaply first

**This step is why the skill exists.** Before designing anything, list every decision this plan will
depend on, and for each one ask: *how do we know?*

| The plan depends on… | What we believe | How we know | Settle it by |
| :--- | :--- | :--- | :--- |
| … | … | an experiment (link) / research (link) / the founder said so / **we are guessing** | … |

Look in `experiments/` and `research/` first; the answer may already be there. Research is dated, so check
that a fact you are about to rely on is still true.

For each row marked "we are guessing", choose the cheapest way to stop guessing:

1. **Look it up** (minutes to an hour): read the documentation, the standard, the competitor's page. Write
   what you found in `research/` with the source and the date.
2. **Ask a specialist** (minutes): a specific question to the agent who would know.
3. **Run an experiment** (an hour to a day): build the smallest thing that answers the question, with the
   `run-experiment` skill. Use this when the answer depends on how something behaves and not on what a
   document says: does this service do what we need, is it fast enough, can a real user follow this screen,
   will anyone click.
4. **Ask {{FOUNDER}}**, when it is a preference or a business choice that only they can make.
5. **Accept it as a named risk**, when being wrong would be cheap to fix later. Write it in the plan's open
   questions.

Unknowns are not only technical. "Will customers pay for this?", "does anyone do it this way in practice?"
and "is this allowed?" are unknowns, and a conversation, a mock-up or an hour of reading often settles
them for less than the build would cost.

**If any unknown could change the shape of the plan, and not only its details, stop here.** Tell
{{FOUNDER}} in plain words what is not known, why it matters, and the research or experiment you
recommend, with how long it should take. Run it once they agree, then come back to this step. Do not write
a full plan around a guess and call the guess an assumption.

If there are no open unknowns, say so in one line with the reason, and carry on. A small feature on
well-trodden ground should pass through this step in a minute.

## Step 4: Decide which specialists this feature needs

Not every feature needs every agent. Ask, for this feature:

| Agent | Consult when… |
| :--- | :--- |
| `product-manager` | Always. Pin down exact scope, acceptance criteria and priority first. A vague requirement is a planning defect, not a detail to sort out while building. |
| `{{INDUSTRY_EXPERT}}` | [WRITE: the trigger in this product's terms, for example "The feature encodes any part of how a clinic runs its day (most do). Confirm it is how the job is done, not generic software in a clinic costume."] |
| [WRITE: one row per standards specialist] | [WRITE: the trigger, naming the data, activity or interface the standard governs] |
| `ui-ux-designer` | The feature has anything a person sees or touches. Do not plan it blind to where it sits in the navigation, its key screens, and its empty, loading and error states. |
| `{{ARCHITECT}}` | The feature needs something new in the infrastructure (a new service, data store, background job or external integration) and does not fit what is already there. |
| `security-engineer` | [WRITE: the trigger in this product's terms: sign-in, permissions, and the specific sensitive data this product holds] |
| `devops-engineer` | The feature changes how the product is run locally, tested, deployed or monitored, or adds a running cost. |
| `business-strategist` | The feature involves a judgement call: who it is for, whether it is worth building now, what the smallest useful version is, anything touching price or plans, or a build-versus-buy choice. |
| [IF legal-privacy-advisor] `legal-privacy-advisor` | [WRITE: the trigger: the personal data, payments, AI output, public claims or contracts this product has] |
| [IF marketing-expert] `marketing-expert` | The feature has a public face (the website, a sign-up page, an email) or changes how the product is described. |
| [IF sales-advisor] `sales-advisor` | The feature exists because of what customers said, or changes what can be promised to one. |
| [IF finance-advisor] `finance-advisor` | The feature has a running cost or a price attached and the margin has not been checked. |
| `test-engineer` + `qa-engineer` | Always. Define what "done" and "tested" mean before code exists. |

**Ask a specific question, with the actual requirement text**, not "review this". For example:
[WRITE: two real example questions for this product, one to a specialist and one to the architect.]

Send independent consults in one message so they run in parallel. Give each agent the requirement, the
relevant findings from step 3, and the question.

[WRITE: the stronger-model paragraph, or remove it: "**Run planning consults on the stronger model.** <the
opus agents> are already set to `opus`. For the others, pass `model: "opus"` on the Agent call when the
consult is for a plan. A plan is where a wrong call costs a rebuild, so this is the cheap place to spend
judgement. Questions to the same agents during the build can use their default."]

[IF counterview] **Counterview rule.** Send `[WRITE: specialist]` and `[WRITE: counterview]` the same
question at the same time. When they disagree, put both positions in the plan, make a call or list it as a
decision for {{FOUNDER}}, and give the reason. Do not average the two views or drop one.

**When specialists disagree**, do not smooth it over. The plan states each position, your recommendation
and why, and lists it under "Decisions for you" if it is {{FOUNDER}}'s to make.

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
Each decision {{FOUNDER}} needs to make before this can be built: the question, the options, what each
costs, and the recommendation. "None" if there are none.

## Scope
What is being built, stated precisely. Resolve ambiguity in the requirement here. Say what is out.

## Acceptance criteria
Concrete and testable. Copy from the requirements and sharpen; never leave them vaguer than you found them.

## Evidence and unknowns
The table from step 3, as it stands now: each thing the plan depends on, and how we know.

## [WRITE: one section per specialist, e.g. "Clinic workflow notes"]
What the specialist said that shaped the design, or "n/a" with the reason.

## Design and user experience
Where it sits in the navigation, the key screens, the empty, loading and error states, and a link to the
mock board under design/. Or "nothing a person sees". (ui-ux-designer)

## Architecture and data
Components, data, background work, external services. For each external service: the project's interface
to it, its local stand-in, and the cost. Or "fits what exists; nothing new". ({{ARCHITECT}})

## Security
What is sensitive here, how it could be abused, the controls required. Or "no security-sensitive surface",
with the reason. (security-engineer)

[IF legal-privacy-advisor] ## Legal and privacy
What personal data, consent, payments or public claims are touched, the exposure, the change that shrinks
it, and the questions for a lawyer. Not legal advice. Or "none", with the reason. (legal-privacy-advisor)

[WRITE: only when the team has no `legal-privacy-advisor`: a section "## Questions for a professional",
with the text "Anything in this feature that needs a lawyer, an accountant or an auditor, worded so it
could be sent as it is. Or 'none'." Otherwise remove this marker.]

## Business view
Is it worth building now, for whom, the smallest version that would tell us if we are right, and what it
costs to run. (business-strategist[WRITE: ", with " and the names of any sales, marketing or finance advisors on the team; otherwise nothing])

## Running it
Changes to local setup, pipeline, deployment and monitoring, and the monthly cost. Or "no change".
(devops-engineer)

## Test plan
What gets automated tests and at which level, what QA checks by hand, what is not tested and why.
(test-engineer + qa-engineer)

## Open questions
Anything unresolved, including risks accepted in step 3 and follow-up experiments worth running. Do not
hide these to make the plan look finished.

## Task breakdown
Concrete, ordered steps, each small enough to build and check on its own. Mark the first step that
produces something {{FOUNDER}} can see.
```

The first approved plan on a project also settles the stack, the layout of `{{CODE_DIR}}`, the local setup
and the commands, and records them in `requirements/architecture.md` and the Commands section of
`{{RULES_FILE}}`.

## Step 6: Get an explicit yes before building

Present the plan to {{FOUNDER}}: the "In plain words" section, the "Decisions for you", the open
questions, and a link to the full document. Use plan mode if it is available.

Wait for a clear yes. A question is not a yes. When they approve, mark the plan `Approved` with the date.
Nothing is implemented against a plan that is still `Draft`.

## Step 7: Build to the plan, and keep the plan true

- `software-engineer` builds from the task breakdown. The definition of done is in `{{RULES_FILE}}`.
- If building shows the plan was wrong about something that matters, **update the plan document** and tell
  {{FOUNDER}} what changed and why. Do not quietly build something different. A plan that has drifted from
  reality is worse than no plan.
- If building turns up a new unknown, treat it the way step 3 does: settle it cheaply, write it down, then
  carry on.
````
