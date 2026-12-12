# Template: project instructions

**File:** `CLAUDE.md` when the project has none. When a `CLAUDE.md` already exists, leave it alone and write
this content to `.claude/rules/team-and-process.md` instead (Claude Code loads rules files alongside
`CLAUDE.md`), with these changes:

- the title is `# Team and process`;
- "What this is" shrinks to the founder paragraph (who decides, plain words) and the goal from the
  interview, under the heading "Who you are working with";
- "Status" is dropped;
- a line straight after the title says: "This file adds to `CLAUDE.md`. Where the two differ, `CLAUDE.md`
  wins.";
- the hard boundaries gain: "These rules apply to every agent, including any that were here before the
  team was set up.";
- "Stack" and "Commands" describe what the project already has, and point to the founder's files for
  detail without copying their rules.

## Fill notes

- Keep it short. This file is read into every session, so every line costs attention. Aim for under 180
  lines with the team table filled in. Detail belongs in the agents, the skills and the documents this file
  points to.
- **Hard boundaries** are the most important section for a founder who cannot review code. Keep the fixed
  ones. Add the product-specific ones the founder stated or approved under "Rules I'd write into the team"
  in the proposal (for example "no real patient data anywhere outside production", "AI-written text never
  reaches a customer unreviewed"), each marked "(founder, date)" or "(agreed at set-up, date)".
- **The team table** lists every agent on the roster, including any the founder already had. "Use for" is
  a few words, not the whole description.
- **Workspace layout:** for an existing project, describe the layout that is there and add only the new
  folders. Do not tell the team that code lives in `code/` if it lives in `src/`.
- **Stack:** provisional, as approved in the proposal, in four or five lines.
- If the founder gave rules of their own during the interview, they go under "Decisions so far" with the
  date.

## Template

````markdown
# {{PROJECT}}

## What this is

[WRITE: three to five sentences: what the product is, who it is for, the goal the founder set, and the
stage it is at. Plain words.]

{{FOUNDER}} is the founder and makes the decisions. They may not be technical: explain things in plain
words, define a term the first time you use it, and lead with a recommendation.

## Status

[WRITE: one or two lines: "{{DATE}}: team set up. No requirements beyond the starter PRD, no code yet."
or the equivalent for an existing project.] Keep this section to a few lines and update it when a plan is
approved or a feature is done.

## How we work

The order is **find out → plan → build**. Do not skip a stage.

1. **Find out.** A decision that rests on something nobody has checked is settled by research or a small
   experiment before anyone plans around it. Use the **`run-experiment`** skill. Research notes go in
   `research/`; experiments go in `experiments/<name>/` with a README giving the question, what was tried,
   what was found and the decision. Experiment code is disposable and never becomes product code.
2. **Plan.** No new feature is built without a plan marked `Approved` in `requirements/plans/`. Use the
   **`plan-feature`** skill: it settles the unknowns, consults the specialists the feature needs, writes a
   plan with a plain-words summary, and waits for {{FOUNDER}}'s explicit yes. Bug fixes and small
   extensions of planned work do not need a new plan.
3. **Build, then check.** A feature is done when:
   1. the tests the plan defines pass, and the change has been run for real, not only unit-tested;
   2. `security-engineer` has reviewed anything touching sign-in, permissions, personal or sensitive data,
      payments or secrets;
   3. [WRITE: one line per standards specialist: "`<agent>` has reviewed anything touching <what it
      governs> and returned *conforms*" for a specification, or "…and returned *no must-fix findings*" for
      a regulatory specialist. Omit if there are none.]
   4. `qa-engineer` has verified the plan's acceptance criteria by using the feature as a user would;
   5. the documentation in `docs/` is updated in the same change;
   6. {{FOUNDER}} has been told in plain words what now works, what does not, and what is still open.

## Hard boundaries

- **Nothing that costs money or is hard to undo without {{FOUNDER}}'s explicit yes for that specific
  action**: creating or changing real cloud resources, deploying to production, buying or registering
  anything, deleting data or infrastructure, sending messages to real people. Say what it does, what it
  costs and how to undo it, then wait.
- **Never print, log or commit secrets**, including the contents of any `.env` file.
- **Do not delete or overwrite {{FOUNDER}}'s documents** (requirements, research, notes). Propose changes.
- **No real customers' data outside production.** Tests, experiments and local runs use made-up data.
- **Commit and push only when asked.**
- [WRITE: the product-specific boundaries the founder stated or approved in the proposal, one line each, marked "(founder, date)" or "(agreed at set-up, date)". Omit if none.]

## Workspace layout

| Path | Contents |
| :--- | :--- |
| `{{PRD}}` | The requirements: what is being built and why. [WRITE: for a document this skill created: "Kept by `product-manager`; {{FOUNDER}}'s guidance in it overrides everything else." For a document the founder already had: "{{FOUNDER}}'s document. `product-manager` proposes changes and makes them only when {{FOUNDER}} agrees."] |
| `requirements/plans/` | One plan per feature, each `Draft`, `Approved` or `Superseded`. |
| `requirements/architecture.md` | The decided stack and architecture, with reasons. Created by the first approved plan. |
| `requirements/roadmap.md` | The high-level order to build in, kept by `product-manager`. An order, not a plan. Created when first needed. |
| `research/` | Dated notes worth keeping and citing. Start with the domain brief. Check a fact before relying on it. |
| `experiments/` | One folder per experiment. Where uncertain work starts. |
| `design/` | Mock boards: static HTML a browser can open, one folder per plan or experiment. Created when first needed. |
| `{{CODE_DIR}}` | The product's code. [WRITE: "Created when the first plan is approved; its layout is decided by that plan." or a description of what exists.] |
| `docs/` | Documentation for the code and for users, kept in step with the code. Created when first needed. |
| `TEAM.md` | {{FOUNDER}}'s guide to the team. |

## The team

Specialist agents live in `.claude/agents/`. The main session coordinates: it decides whom to ask, puts
their answers together, and brings {{FOUNDER}} one recommendation.

| Agent | Use for | Model |
| :--- | :--- | :--- |
[WRITE: one row per agent on the roster, in the order: product-manager, the specialists, ui-ux-designer,
the architect, software-engineer, security-engineer, test-engineer, qa-engineer, devops-engineer,
business-strategist, then the other business advisors and technical-writer if present.]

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

- **{{FOUNDER}} makes the structural calls**: scope, priorities, architecture, money, anything customers
  will notice. Bring one clear recommendation with its trade-offs, not a list of options.
- **Be objective.** When asked how good an idea, a plan or the product is, say where it is right, then the
  qualifiers plainly, then what you would do. Never soften a real risk and never invent one.
- **When something waits on a yes only {{FOUNDER}} can give**, put it in its own short block that starts
  **NEEDS YOUR DECISION:** and names the exact choice and what happens by default. Do not bury it in a
  progress update.
- **Do the work yourself; ask only for what you cannot do or may not decide.**

### Decisions so far

[WRITE: the choices made in the set-up interview, each with the date: the cloud, the provisional stack,
who the first customers are, any rule the founder stated. One line each.]

## Stack (provisional)

[WRITE: four or five lines, as approved in the proposal.] This is a starting point. The first approved plan
confirms or changes it and records it in `requirements/architecture.md`; from then on that file is the
authority and this section becomes a pointer to it.

## Commands

[WRITE: for a fresh project: "None yet. The first approved plan adds the commands to start, test and
reset the project here." For an existing project: the commands it already has, from its package manifest or
README.]

## Keeping the team sharp

The team gets better only if what is learned gets written down where the next session will read it.

- **When {{FOUNDER}} makes a ruling that changes how a specialist should work, add it to that agent's
  file**, with the date and their words where possible. A ruling that affects everyone goes in this file.
  (An agent {{FOUNDER}} wrote themselves is theirs: propose the change and let them make it or agree to it.)
- **When an agent keeps giving thin or wrong answers**, fix its file: add the file it should have read,
  the rule it missed, or the border it crossed.
- **When a fact in an agent or in `research/` turns out to be wrong or out of date**, correct it there.
- Keep this file short. Move detail into the agents, the skills and the documents under `requirements/`.
````
