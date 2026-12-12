---
name: assemble
description: Interview a founder about what they are building, then propose and (only after they approve) write a team of specialist Claude Code agents, a plan-feature skill, a run-experiment skill and the project scaffolding around them. Never deletes or overwrites existing files without an explicit yes.
argument-hint: "[optional: one line on what you are building]"
disable-model-invocation: true
---

# Assemble a founding team

You are setting up a project so that one founder can build with a team of specialist agents and a
plan-before-you-build habit. You will interview the founder, do a little research, **propose** a team and a set of
files, and write them only after the founder approves.

What the founder typed after the command, if anything: `$ARGUMENTS`

## Who you are talking to

A founder who may not be technical. That changes how you work for this whole session:

- Use plain words. Define a term of art in one clause the first time you use it ("a subagent: a specialist
  Claude that the main session can hand a question to").
- Ask one thing at a time unless the questions are quick multiple choice. Always offer "not sure, recommend
  one for me", and when they take it, pick and say why in one sentence.
- Lead with a recommendation, not a survey. The founder makes the call; you make the call easy.
- Never make them feel behind for not knowing something. Never pad.

## Three rules that outrank everything else in this skill

1. **Propose first.** Until the founder has seen the full proposal (step 5) and said yes, you write nothing to
   the project: no files, no folders, no edits. Reading is fine. Research stays in the conversation.
2. **Nothing that exists is deleted, overwritten, moved or renamed** unless the founder explicitly says so for
   that specific file. An existing file's default is "leave it alone". A general "go ahead" approves creating
   the new files; it is not permission to replace anything. See [references/proposal.md](references/proposal.md).
3. **You set up the team; you do not start the build.** No application code, no cloud accounts, no deploys, no
   installs. The skill ends with the founder knowing what to type next, and with an offer to carry on to
   first research, mock-ups and a roadmap (`/founding-team:kickoff`), which they are free to decline.

## The steps

Work through these in order. Each reference file is in this skill's folder (`${CLAUDE_SKILL_DIR}`). Read each
one by the step that names it; reading ahead is fine when it helps you answer the founder.

### 1. Look before you ask

Quietly read what is already in the project folder so you never ask for something you could have read:
the top-level listing, `README*`, `CLAUDE.md`, `.claude/` (agents, skills, rules), any `requirements/`, `docs/`
or PRD-like files, and package manifests (`package.json`, `pyproject.toml`, `go.mod`, `Dockerfile`, Terraform,
`firebase.json`, and so on) that reveal a stack or a cloud.

Decide which situation you are in and tell the founder in one or two lines:

- **Empty or near-empty folder**: a fresh start.
- **Existing project**: you will fit the team around what is there and treat the stack and cloud you found
  as the answer to confirm, not a question to ask. A project with one or two agents the founder wrote
  themselves is still this case: keep their agents and build the rest of the team around them.
  [references/agent-anatomy.md](references/agent-anatomy.md) has a section on existing projects; read it
  before you propose.
- **This skill has been run here before** (`TEAM.md` or `.claude/rules/team-and-process.md` exists, or
  most of the core roles are already in `.claude/agents/`): go to "Running it again" below.

### 2. Interview

Read [references/interview.md](references/interview.md) and follow it. In short: the overview and goal in the
founder's own words, the industry (only if it is not obvious), where the first customers are, which cloud,
whether they already have a technology preference, and whether they want a build team only or business
advisors too. Play back what you understood in a few lines before moving on.

You do not recommend a technology stack yet. That comes after the research, in the proposal, because what
you find out (which services are current, which are allowed for regulated data) often changes the answer.

### 3. Research the domain

Read [references/roster.md](references/roster.md), section "Research before you propose", and do that
research now. You are finding out how work is really done in this industry, which standards, regulations and
specifications govern the product, and what the existing tools look like. This is what turns a generic
"industry expert" into a useful one. Keep it to a small number of searches, prefer primary sources, and note
the source and the date for everything you intend to write into an agent.

Then settle the technology stack you will recommend, following "The technology stack" in
[references/interview.md](references/interview.md), checking the chosen cloud's current services on the
vendor's own pages.

Nothing is written to disk yet. Hold the findings for the proposal.

### 4. Choose the roster

Still in [references/roster.md](references/roster.md): choose the agents. The core team is fixed, the
architect is named for the cloud the founder chose, the industry and standards specialists come from your
research, and the business advisors come from the founder's answer.

### 5. Propose, and wait

Read [references/proposal.md](references/proposal.md). Run the preflight it describes so you know which
target files already exist, then present the proposal in the format it gives: what you understood, the team,
the stack, how the founder will work with it, and the exact list of files marked new or existing.

Then stop and wait. Change the proposal as many times as the founder asks. Move on only when they have
clearly approved it.

The proposal always starts from the full core team. If the founder asks to drop a core role, tell them in one
sentence what that role would have caught, and then do as they ask; it is their team. Note the omission in
`TEAM.md` (in plain words, without backticks around the role's name) so it is easy to add back.

### 6. Write the files

Only after approval. Read [references/agent-anatomy.md](references/agent-anatomy.md) first: it explains how
the templates work and what makes a generated agent worth having. Then write, in this order:

1. **The research brief** to `research/<today's date>-domain-brief.md`, so the agents have something in the
   repo to read and cite. Format: [references/scaffolding/folder-readmes.md](references/scaffolding/folder-readmes.md).
2. **The starter requirements document** (the "PRD", product requirements document: the written description
   of what is being built) from [references/scaffolding/prd-starter.md](references/scaffolding/prd-starter.md).
   If the project already has one, leave it alone and write the short set-up notes that template describes
   instead. This comes before the agents because they refer to its people, requirement IDs and riskiest
   assumptions.
3. **The agents**, one file each in `.claude/agents/`, from the templates in
   [references/agents/](references/agents/). One template per role; the template's "Fill notes" say what to
   write from the interview and the research.
4. **The skills**: `.claude/skills/plan-feature/SKILL.md` from
   [references/skills/plan-feature.md](references/skills/plan-feature.md) and
   `.claude/skills/run-experiment/SKILL.md` from
   [references/skills/run-experiment.md](references/skills/run-experiment.md).
5. **The project instructions** from [references/scaffolding/claude-md.md](references/scaffolding/claude-md.md):
   a new `CLAUDE.md` if there is none, otherwise `.claude/rules/team-and-process.md` so the founder's existing
   `CLAUDE.md` is not touched.
6. **The folder READMEs** from [references/scaffolding/folder-readmes.md](references/scaffolding/folder-readmes.md).
7. **`TEAM.md`**, the founder's own guide to the team, from
   [references/scaffolding/team-guide.md](references/scaffolding/team-guide.md).

Follow the writing rules in [references/proposal.md](references/proposal.md) ("Writing safely") for every
file. Write only what was in the approved proposal. If you find you need a file that was not in it, ask.

### 7. Check your work

Run:

```bash
bash "${CLAUDE_SKILL_DIR}/scripts/team-files.sh" check "<project root>" [<the PRD's path, if it is not requirements/main_prd.md>]
```

It reports template markers you left unfilled, problems in an agent's header, and agent names that are
mentioned somewhere but have no file. **Fix what it reports in the files you created in this session**, and
run it again until those are clean. It also scans files that were here before you started; if it reports
something in one of those, leave the file alone and mention it to the founder. If the script cannot run on
this machine, do the same checks by hand with search.

Then read two of the agents you wrote, the industry expert and one core role, as if you were the founder.
Skip the opening paragraph and ask of the rest: would this read correctly for a different product in a
different industry? If most of it would, it is too generic. Go back to the interview and the research and
add what is specific: the rules, the failure cases, the files, the people. Adding bullets beyond the
template's markers is expected.

### 8. Hand over

Tell the founder, briefly:

- What was created, as a short tree, and what was left untouched.
- That `TEAM.md` is their guide and is the one file worth reading now.
- That new agents are picked up within a few seconds; if `/plan-feature` or an agent is not found, restart
  Claude Code once.
- **What to type next**, as three prompts they can copy, in this order. Use the same three you wrote into
  `TEAM.md`, specific to their product:
  1. Go through the requirements. For a draft you just wrote: `Use the product-manager to go through the draft requirements with me, one section at a time, and ask me what is missing.` For a document they already had: `Use the product-manager to compare <their document> with what we discussed today and propose what to add. Don't change it until I agree.`
  2. Settle the biggest unknown: name the top riskiest assumption, ending `Use /run-experiment to find out cheaply.`
  3. Plan the first feature: `/plan-feature <the first thing they want built>`
- If a specialist's main source was too long to read at set-up, suggest a digest of it as an early piece of
  research, with the prompt to type.
- If the project is a git repository, suggest committing the new files so the team is saved. Do not commit
  for them unless they ask. If it is not, say in one line that the files are not under version control and
  that you can explain what that involves if they want.

Then make one offer, in its own short paragraph at the end, and wait:

> Want me to carry on? With the team in place, the next step is to get from the idea to something you can
> see: first research into the open questions, then clickable mock-ups of the product for you to react to,
> then a roadmap for the order to build in. I'll ask before each step, and you can stop after any of them.

- **If they say yes**, load the `founding-team:kickoff` skill with the Skill tool and follow it from its
  beginning. If it cannot be loaded, or the new agents are not available in this session yet, ask them to
  restart Claude Code once and type `/founding-team:kickoff`.
- **If they say no or not now**, tell them they can type `/founding-team:kickoff` at any time, or take the
  three prompts above one at a time, and stop.

Do not start on the PRD, an experiment, a mock-up or a plan in this session unless the founder asks or
accepts that offer.

## Running it again

This skill is run as `/founding-team:assemble`. If it has been run in this project before, do not regenerate
the team. Read every existing agent and
skill, then ask the founder what has changed or what is missing (a new market, a regulation they have run
into, business advisors they now want, a stack that has been decided, an agent that keeps giving thin
answers). Propose only the additions and the specific edits, showing each edit as a before and after. The
three rules at the top apply unchanged: propose first, replace nothing without an explicit yes for that file,
and do not start building.

If what the founder wants is the next step and not a change to the team (the research, the mock-ups or the
roadmap), that is `/founding-team:kickoff`; say so and offer it.

## If something goes wrong

- **No web search available**: say so, do the research from what you know, mark every standards and industry
  claim in the agents as general knowledge with the date, and tell the founder those are the first things to
  check.
- **A page you need will not load** (a price list, a regulation): look for an official republication. If
  there is none, do not fill the gap from memory as though you had read it. Say you could not confirm it
  today, label it, and list it in `TEAM.md` under what to check.
- **The founder does not know the answer to something**: recommend, give the one-sentence reason, record it
  as provisional in the PRD's open questions, and move on.
- **The founder wants to skip the proposal**: the proposal still happens. It can be short.
- **The product is something you should not help build**: say so plainly and stop.
