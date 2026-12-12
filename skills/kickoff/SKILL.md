---
name: kickoff
description: Take a project that already has its founding team from an idea to a proof of concept and a plan, in three offered stages - first research with the team, clickable mock-ups of the whole product, then a high-level roadmap - and stop there. Use only when the founder types /founding-team:kickoff or accepts the offer made at the end of /founding-team:assemble. Asks before each stage and never overwrites existing files.
argument-hint: "[optional: research, mock-ups or roadmap, to go straight to that stage]"
---

# Kick off: from an idea to a proof of concept and a plan

The founder has a team (set up by `/founding-team:assemble`) and an idea. This skill takes them through
three stages, each one offered and each one optional:

1. **First research**, done by the team: settle what can be settled by reading.
2. **Mock-ups**: a clickable picture of the whole product, run as the project's first experiment.
3. **A roadmap**: the high-level order to build things in, drawn from what the first two stages showed.

Then it stops. The founder ends with something they can open and click, and a plan they have approved.
What gets built after that, and when, is their judgement, one feature at a time with `/plan-feature`.

What the founder typed after the command, if anything: `$ARGUMENTS`

## Who you are talking to

A founder who may not be technical. Use plain words, define a term of art in one clause the first time you
use it, lead with a recommendation, and never pad. Each stage ends with a short plain-words summary before
the next offer.

## Rules that outrank everything else in this skill

1. **Offer each stage, and wait.** Before a stage, say in a few lines what it will do, what files it will
   create and that it uses several specialists (so it takes longer and uses more of their Claude usage than
   a chat). Start only on a clear yes. The founder can skip a stage, stop after any stage, or come back
   later; say so.
2. **Nothing that exists is deleted, overwritten, moved or renamed** unless the founder says so about that
   specific file. Create new files only. Three kinds of file the team owns may be added to: the index
   tables in `research/README.md` and `experiments/README.md`; the requirements document when the set-up
   created it (through `product-manager`); and the status and decisions in the team's rules file (see
   "Keeping the project rules current"). If the founder already had their own requirements document,
   `product-manager` proposes changes and makes them only when the founder agrees.
3. **No product is built here.** No application code, nothing in the code folder, no installs, no build
   tools, no cloud accounts, no deploys, nothing that costs money, no message to a real person. Mock-ups
   are static files with made-up data. The project's own hard boundaries (in `CLAUDE.md` or
   `.claude/rules/team-and-process.md`) apply as well.
4. **The specialists do the specialist work.** You coordinate: decide whom to ask, give each one a specific
   question with the actual text, put the answers together and bring the founder one recommendation. Send
   independent questions in one message so the agents work in parallel. When two specialists disagree,
   show both positions and recommend one.
5. **Wait for the specialists before you report.** A stage's work is not done until every specialist you
   asked has answered and the files are written. Do not end your turn with "the designer is working on
   it": the founder may close the window, and the work is lost part way. Stay with it until the stage's
   step is finished, then report. If a step has to carry on in the background, say so in one line, ask the
   founder to keep the window open, and say what they will see when it is ready.
6. **Say what is known and what is guessed.** Every finding carries how it is known, and nothing is
   presented as checked when it was not.

## Before you start

Read, quietly: the project rules (`CLAUDE.md`, `.claude/rules/team-and-process.md`), `TEAM.md`, the
requirements document those name, the domain brief and anything else in `research/`, `experiments/`,
`design/`, `requirements/`, and the project's `run-experiment` skill in `.claude/skills/`.

Then work out where the project is, and tell the founder in one or two lines:

- **No team yet** (no agents in `.claude/agents/`): say that the team comes first, that
  `/founding-team:assemble` sets it up, and stop.
- **The specialists cannot be called** (the agent files exist but were written a moment ago and are not
  offered yet): ask the founder to restart Claude Code once and type `/founding-team:kickoff`. Do not
  stand in for the specialists yourself.
- **Part of this has been done** (research notes beyond the domain brief, `experiments/product-vision/`,
  `design/product-vision/` or `requirements/roadmap.md` exist): say what is there and offer the next stage
  that is missing. Do not redo a finished stage unless the founder asks; then propose the changes instead
  of regenerating.
- **A stage was started and not finished.** A folder existing does not mean its stage is done. Stage 1 is
  done when each agreed question has a note and a row in the index. Stage 2 is done when
  `design/product-vision/index.html` exists and the write-up in `experiments/product-vision/README.md`
  records the founder's reaction and a decision. Stage 3 is done when the roadmap's status is `Approved`.
  If a stage stopped part way (pages with no `index.html`, a write-up still marked `Running`, a roadmap
  still `Draft`), say what is there and what is missing, and offer to finish it from where it stopped.
  Keep what was already written; do not start the stage again.
- **Nothing yet**: offer stage 1.

In any of these cases, if a stage is finished and the team's rules file does not say so yet, bring it up
to date first (see the next section) and tell the founder in one line that you did.

## Keeping the project rules current

The team's rules file is read at the start of every session, so it must not go on saying "team set up,
nothing decided" after the founder has approved a roadmap. At the end of each stage, and again at "Stop
here", update it.

**Which file.** If `.claude/rules/team-and-process.md` exists, that is the team's file; update it and
leave `CLAUDE.md` alone, because `CLAUDE.md` was the founder's before the team arrived. Otherwise
`CLAUDE.md` is the team's file if it has the set-up's "Decisions so far" heading. If neither is true, the
rules belong to the founder: show them the lines you would add and where, and add them only on their yes.

**What changes, and nothing else:**

- **"Status"** (in `CLAUDE.md`; the separate rules file has no such section, so skip it there). Replace
  its lines with one or two that are true today: the date, which kickoff stages are done, where the
  mock-ups and the roadmap are, whether the roadmap is `Draft` or `Approved`, and that no code exists yet.
- **"Decisions so far"**. Add one dated line for each decision the founder made in this stage, in their
  words where possible, at the end of the list. Only what they decided: not findings, not proposals, not
  what a specialist recommended. Where the roadmap or the write-up records the detail, point to it instead
  of repeating it. If a new decision replaces an earlier line, keep the earlier line and mark it
  "(changed <date>, see below)".

Every other section stays exactly as it was, including the provisional stack, which only the first
approved plan changes. This file costs attention in every session: a stage should add a handful of lines,
not a summary of the stage.

If the founder named a stage after the command, go to that offer, and say in one sentence what an earlier
stage they are skipping would have added.

## Stage 1: First research

**The offer.** Something like: "First I'd have the team look into the open questions that reading can
answer, so the mock-ups and the roadmap rest on more than a guess. I'll show you which questions before I
start. It adds a few dated notes under `research/`. Shall I?"

**Choose the questions.** The set-up research was a quick pass to choose the team. This stage goes after
what the first version of the product depends on. Collect candidates from:

- "Riskiest assumptions" and "Open questions" in the requirements document (or the set-up notes);
- "What I could not confirm" in the domain brief, and "What to check for yourself" in `TEAM.md`;
- what the mock-ups will need: how the products a customer would compare this one to handle the main task.

Keep the three to five that reading could settle and that would change what gets designed or built first.
Show the founder the list, one line each with why it matters, and let them add, drop or reorder before
any research starts. A question that only real people can answer (will they pay, will they switch) is not
for this stage; say so and carry it to the roadmap's "Still to find out" list.

**Run it.** Give each question to the specialist who would know what a good answer looks like, in
parallel, and follow the project's `run-experiment` skill for how research is done and written up: primary
sources first, the date read, and each fact labelled with how it is known. One question per note. Keep the
searching modest; web search is a shared, limited resource.

**Write it up.** One note per question at `research/<YYYY-MM-DD>-<topic>.md`, using the headings the
`run-experiment` skill gives, and a row for each in the `research/README.md` index. Have `product-manager`
close or reword the questions and assumptions each note settles, under rule 2.

**Tell the founder**, in plain words: each question, the answer in a sentence, how sure it is, and what
it changes. Then list what is still unknown. Then offer stage 2.

## Stage 2: Mock-ups of the whole product

This is the project's first experiment. The question it answers: *is this the product the founder means,
and could a first customer find their way through it?* A clickable picture settles that in an afternoon;
finding out after the product is built costs months.

**The offer.** Something like: "Next I'd have the designer build clickable mock-ups of the product: pages
you open in your browser and click through, with made-up data. Nothing works behind them; they show what
it would be like to use. First I'll show you which parts I'd include. Shall I?"

**Agree what goes in.** With `product-manager`, pick the three to five journeys that carry the idea: for
each kind of person in the requirements, the main thing they come to do, plus the one moment that makes
this product different from what exists. Show the founder the list in plain words ("a receptionist moves an
appointment", "a patient fills in the intake form on a phone") and wait for their yes or their changes.
This is a picture of the vision, so it may show more than the first release will have; the roadmap decides
the order.

**Set it up as an experiment.** Create `experiments/product-vision/README.md` with the headings the
`run-experiment` skill gives, and fill in the question, the decision it feeds (what goes in the roadmap,
and in what order) and the rule, before anything is designed: what reaction from the founder means "yes,
this is it" and what means "not yet".

**Build the mock board.** Ask `ui-ux-designer` for a mock board at `design/product-vision/`, giving it the
agreed journeys, the people, the relevant requirements and the research. It follows its own briefing:

- static HTML with one shared stylesheet, opened straight from the folder, with an `index.html` that
  tours the journeys in order;
- made-up data only, and realistic: real-sounding names, amounts and dates for this industry, never
  "lorem ipsum" and never a real person's or customer's details;
- every page marked as a mock-up, so nobody mistakes it for a working product;
- the least technical, most hurried user from the requirements is the one it is designed for;
- at least one unhappy path per journey (nothing there yet, something went wrong).

If the product has no screens, mock the experience it does have: the first ten minutes with it, as sample
requests and responses, messages or documents a person can read through.

**Check it before the founder sees it.** The designer does not sign off its own work. Ask the industry
specialist whether this is how the work is really done and whether the words are the ones practitioners
use. If the team has a standards or regulatory specialist and a journey touches what it governs, ask it
too. Ask `product-manager` whether the journeys match the requirements. Have the designer fix what
matters.

**Show the founder.** Give the path to `design/product-vision/index.html` and how to open it (double-click
it in their file browser, or offer to open it for them). Ask them to click through as a customer would and
say what feels right, what feels wrong and what is missing. Offer up to two rounds of changes; after
that, further changes go in the write-up as decisions for the roadmap.

**Write it up.** Complete `experiments/product-vision/README.md`: what was built, with a link to the
board; what the founder said, in their words where possible; what the specialists flagged; the decision
under the rule; and what it changes. Add the row to `experiments/README.md`. Have `product-manager` add or
reword the requirements the review settled, under rule 2, each with a testable acceptance criterion. What
the founder liked but did not confirm stays an open question.

Then say in three or four lines what they now have, and offer stage 3.

## Stage 3: The roadmap

**The offer.** Something like: "Last, I'd have the team work out the order to build this in: a short
roadmap, with what a customer can do at the end of each stage and what we need to find out before it. It's
one page, `requirements/roadmap.md`, and nothing gets built from it until you approve a plan for each
stage. Shall I?"

If there are no mock-ups, say in one sentence what the roadmap will lack (nobody has checked the picture
with the founder, so the stages rest on the written requirements alone), then do as they ask.

**Draft it.** Read [references/roadmap.md](references/roadmap.md) for the format and how to choose the
stages. Have `product-manager` propose the stages from the requirements, the research and the experiment.
Then consult, in parallel, each with a specific question:

- the cloud architect: what has to exist before anything else can, and which early choice would be
  expensive to reverse;
- `software-engineer`: which stages are small, medium or large next to each other, and whether the order
  makes each stage usable on its own;
- `security-engineer`: what cannot be added afterwards and so belongs in the first stage;
- `business-strategist`: which stage is the first a customer would pay for or commit to, and whether
  anything before it can be dropped;
- the industry specialist, and any standards or regulatory specialist: whether a first customer could use
  stage 1 in a real working day, and what the rules require before real customers touch it.

Skip any of these the team does not have. Put the answers together into one sequence. Where two
specialists want a different order, show both and recommend one.

**Write it** to `requirements/roadmap.md` with the status `Draft`. If that file already exists, leave it
and show the founder the changes you would make, as before and after.

**Walk the founder through it**: the plain-words section, then the decisions that are theirs, one at a
time. Change it as often as they ask. When they clearly approve it, set the status to `Approved` with the
date. A question or a comment is not approval.

## Stop here

First bring the team's rules file up to date, as "Keeping the project rules current" describes. Then tell
the founder, briefly:

- What they have now, as a short tree: the research notes, the mock-ups and how to open them, the
  roadmap.
- That the roadmap is an order, not a commitment. Each stage still starts with `/plan-feature`, which
  checks it properly, and the technology choice stays provisional until the first plan confirms it.
- **What to type when they are ready to build**: `/plan-feature` followed by stage 1 of the roadmap, in
  their product's words. If something on the "Still to find out" list blocks stage 1, give that first, as
  a `/run-experiment` prompt.
- That from here it is their call what to build and when, one piece at a time.
- If the project is a git repository, suggest committing the new files. Do not commit for them unless they
  ask.

Do not start a plan, an experiment or any building in this session unless the founder asks.

## If something goes wrong

- **No web search available**: say so before stage 1. Offer to skip the research, or to write up what the
  specialists know with every claim labelled general knowledge and dated.
- **A source will not load**: look for an official republication. If there is none, say the point could
  not be confirmed today and list it as still unknown. Do not fill the gap from memory as though you had
  read it.
- **A specialist the stage needs is missing**: say which, say what its view would have added, and carry
  on with the team there is. `/founding-team:assemble` can add it later.
- **The founder dislikes the mock-ups outright**: that is a result. Write it up as one, ask what the
  picture in their head is, and offer one fresh attempt from that description.
- **The research or the mock-ups show the idea needs rethinking** (a licence, a rule, a competitor that
  already does it for free): say so plainly at the end of that stage, before offering the next one.
