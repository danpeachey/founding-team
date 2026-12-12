# The proposal, and writing safely

## Preflight: find out what already exists

Before you present anything, build the full list of paths you intend to create and check each one:

```bash
bash "${CLAUDE_SKILL_DIR}/scripts/team-files.sh" preflight "<project root>" \
  CLAUDE.md TEAM.md \
  .claude/agents/product-manager.md .claude/agents/<each other agent>.md \
  .claude/skills/plan-feature/SKILL.md .claude/skills/run-experiment/SKILL.md \
  .claude/rules/team-and-process.md \
  requirements/main_prd.md requirements/plans/README.md \
  experiments/README.md research/README.md research/<date>-domain-brief.md \
  docs design
```

The script only reads. It prints `NEW` or `EXISTS` for each path. If it cannot run, check each path yourself
with the file tools. Either way, every path must have been checked before the proposal goes out.

`NEW` means only that the path is free. It does not mean the file should be created: you write `CLAUDE.md`
*or* the rules file, never both, and no `requirements/main_prd.md` when the founder's requirements live
somewhere else. `docs` and `design` are in the list because the team will write there later; if either
exists and holds something else, see "Existing projects" in `agent-anatomy.md`. Do not show the founder
paths you are not going to create.

For each path that exists, read the file, then decide its default:

| What exists | Default | What you tell the founder |
| :--- | :--- | :--- |
| `CLAUDE.md` | **Leave it untouched.** Put the team's process in `.claude/rules/team-and-process.md` instead, which Claude Code loads alongside it. | "You already have a CLAUDE.md. I won't change it; the team's working rules go in a separate file that loads with it." |
| An agent with the same name or the same job | **Keep theirs.** Do not generate that agent. Build the rest of the team to refer to it. | "You already have a `software-engineer`. I'll keep yours and build around it. Mine would have added <one line: for example, a check for an approved plan before building, and the rules about secrets and spending>; say if you'd like to see the difference." |
| `plan-feature` or `run-experiment` skill | **Keep theirs.** | Same. Say what yours would have added, in one line, in case they want it. |
| A PRD or requirements document, anywhere | **Keep theirs** and point the team at it. Do not create `requirements/main_prd.md`. The team proposes changes to it and edits it only when the founder agrees. What you learned in the interview goes in a short set-up notes file instead (see `scaffolding/prd-starter.md`). | "Your requirements are in `docs/spec.md`; the team will treat that as the requirements document and won't change it without asking you." |
| A folder (`requirements/`, `experiments/`, `research/`) | Use it. Add only files that are new. | Nothing, unless a README in it already exists. |
| A README in one of those folders, or `TEAM.md` | **Keep theirs.** | "Exists, leaving it." |

A founder can change any default. The only way a file that exists gets changed or replaced is the founder
saying so about that file ("yes, replace my software-engineer", "add the section to my CLAUDE.md"). When they
ask to see the difference first, show their version and yours side by side, briefly.

## The proposal

Present it in this order. Keep it to what a founder needs to say yes or no; the detail is in the files.

```markdown
## Proposed team for <project>

**What I understood:** <three or four lines: what it is, who it's for, the goal, where, cloud and stack>

**What I found out** (<date>): <three to five bullets from the research that shaped the team: the rules and
standards that apply, how the work is really done, who else is in the market. Name each rule in plain words
with its usual name ("the US health-privacy law, HIPAA"); leave section numbers and links to the research
brief. Say plainly if something is from a quick search and not yet confirmed.>
<If the research turned up a serious problem, such as a licence the product needs, it goes here in bold.>

### The team

| Agent | What they do for you | Why on this project | Model |
| :--- | :--- | :--- | :--- |
| `product-manager` | Turns your ideas into a clear, written list of what to build | … | stronger / faster |
| … | … | … | … |

<One line per specialist you chose from research, saying what it knows that a general engineer would not.>
<One line saying who on the team covers each rule or standard you found that did not get its own specialist.>
<One line naming anything you considered and left out, and why.>

**About the "Model" column.** Claude comes in a stronger, slower, more expensive version and a faster,
cheaper one. I've put the roles where a wrong call is costly (<name them in plain words>) on the stronger
one and the rest on the faster one. When the team plans a feature it asks the specialists it consults to
use the stronger one for that plan, because a plan is the cheap place to catch an expensive mistake. If
you'd rather keep costs down, say "lower cost" and I'll put everyone on the faster one. If you'd rather the
team used whichever version you are running, say "follow my session". <If the founder already stated a
preference, apply it and say so here instead. With "lower cost", leave out the sentence about planning.>

### The technology (provisional)

<Four or five lines in the format from `interview.md`: what each piece does in plain words, with the
product name in brackets, and the one alternative.> <If part of what they described can be bought off the
shelf, one honest line saying which part, and which part is worth building because it is their idea.> The
first plan the team writes confirms or changes this. If you have a preference, say so now.

### Rules I'd write into the team

<Three to six rules specific to this product that you intend to put in the agents and the project
instructions, in plain words, each marked "you said this" or "I'm proposing this". For example: "Real
patient information never appears in tests or experiments (proposing)." Leave out any the founder objects
to. Rules that are really design decisions belong in the requirements as open questions, not here.>

### How you'll work with it

1. **Find out first.** When something is uncertain, the team researches it or runs a small experiment
   (`/run-experiment`) before anyone plans around a guess.
2. **Plan before building.** `/plan-feature` has the right specialists look at a feature, writes a plan you
   can read, and waits for your yes.
3. **Build to the plan, then check it.** The engineer builds, the testers and reviewers check, and you get a
   plain statement of what works and what doesn't.

You make the decisions. The team's job is to bring you a recommendation and the reasons.

Once the team is set up I'll offer to carry on with it: first research, clickable mock-ups of the product,
then a roadmap. That part is optional and I'll ask before each step.

### What I'll create

<Every path, each marked. Agent briefings may be shown as one line, since the table above names each one.
Every path that already exists is listed on its own line.>

    NEW     TEAM.md                                  ← your guide to the team; start here
    NEW     CLAUDE.md                                ← the working rules Claude reads every session
    NEW     .claude/agents/                          ← <n> briefings, one per team member above
    NEW     .claude/skills/plan-feature/SKILL.md     ← the /plan-feature command
    NEW     .claude/skills/run-experiment/SKILL.md   ← the /run-experiment command
    NEW     requirements/main_prd.md                 ← a first draft of your requirements, from what you told me
    NEW     requirements/plans/README.md
    NEW     experiments/README.md
    NEW     research/README.md
    NEW     research/<date>-domain-brief.md          ← what I found out, with sources
    EXISTS  <path>   → leaving it as it is
    EXISTS  <path>   → your call: keep yours (default), see the difference, or replace

(`.claude` is a hidden folder. If you can't see it in your file browser, ask me to show you what's in it.)

### What I won't do

- Delete, overwrite, move or rename anything that's already here.
- Write any application code, install anything, or touch a cloud account.

**Shall I create these?** Tell me what to change, or say go. You can run `/founding-team:assemble` again
later to add to the team.
```

## What counts as approval

- "Go", "yes", "looks good, do it", "create them": approval to create the files marked `NEW`, and to apply
  exactly the existing-file choices the founder has stated. Nothing more.
- A question, a comment on one row, "interesting", silence about the files: not approval. Answer, revise and
  ask again.
- A change request ("drop the sales one", "I want Azure after all"): revise the whole proposal so it is
  consistent, show the changed parts, and ask again.
- Approval covers the proposal as last shown. If you change the list afterwards, show the change and ask.

## Writing safely

These apply to every file you write in step 6.

1. **Create new files only with the Write tool, and only at paths the preflight marked `NEW`.** If a path
   turns out to exist when you come to write it (the founder may have been working meanwhile), stop and ask.
2. **Never use shell commands to write, move or remove project files**: no redirection, `rm`, `mv`, `cp` over
   a target, `git clean`, `git checkout`, `git restore` or `git reset`. `mkdir -p` for a folder that the
   proposal listed is the one exception.
3. **An existing file changes only when the founder named that file and said how.** Read it first. For "add
   to it", insert your content as one clearly delimited block and leave every other line as it was:

   ```markdown
   <!-- founding-team:start (added <date>; safe to edit) -->
   …
   <!-- founding-team:end -->
   ```

   For "replace it", if the project is a git repository with uncommitted changes to that file, say so and
   suggest committing first; then proceed if they still want it.
4. **Nothing outside the project folder.** Not the founder's home directory, not their global Claude settings,
   not this plugin's own files.
5. **No secrets in anything you write.** If you came across keys or passwords while reading the project, do
   not copy them anywhere; mention to the founder, once, that they are there.
6. **Keep a tally** as you go, so the handover can list exactly what was created and what was left alone.
