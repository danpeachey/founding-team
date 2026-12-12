# How to write an agent worth having

Read this before the proposal if the project already has files, and in any case before writing an agent.

## What separates a useful agent from a generic one

An agent that says "You are a senior security engineer. Follow best practices." adds nothing; the model
already knows how to be that. An agent earns its place through the things the model could not have known:

1. **What is at stake in this project, for this role.** The security engineer for a clinic booking app is
   protecting patient records and the clinic's licence to operate. The one for a restaurant costing tool is
   protecting supplier prices and margins. Say which.
2. **Where to look in this repository.** Named files and folders to read before answering: the PRD, the
   plans, the architecture record, the research brief, the experiments. An agent that reads before it answers
   stays right as the project changes; one that recalls goes stale.
3. **The rules of this project.** The hard boundaries, the decisions already taken, the stack, what must
   never happen.
4. **Its borders.** What it is for, what it is not for, and which agent to hand to instead. This lives in the
   `description`, because that is what the main session reads when deciding whom to ask.
5. **What a good answer looks like.** A short output style: lead with the recommendation, tie findings to a
   requirement or a scenario, say what was not verified.

**The templates are a floor.** Their fixed text is the part that is the same on every project. What makes an
agent useful is what you add: the failure cases of this product, the rules, the people, the files. Add
bullets and short sections beyond the template's markers wherever you have something specific to say.

Test every agent you write: skip its opening paragraph and ask whether the rest would read correctly for a
different product in a different industry. If most of it would, add what you learned in the interview and
the research until it would not.

## The shape of every agent file

```markdown
---
name: <kebab-case, identical to the file name>
description: <one or two sentences: who this is on this project and what to use it for, then "Not for X (use `other-agent`)" for each neighbouring role.>
tools: <comma-separated; from the template>
model: <sonnet | opus | haiku | inherit>
---

<Identity paragraph: the role, the project in one clause, and what is at stake for this role here.>

## Hard boundaries        (only if the role can do damage; keep to what matters)

## What you know          (specialists: the domain knowledge from research, with sources and dates)
## Context you need       (builders: what to read first in this repo)

## How you work in this repo

## Output style
```

Keep the frontmatter to those four fields, one per line. The `description` is a single line: no line
breaks, and wrapped in double quotes whenever it contains a colon followed by a space. Set `model:` to what
the founder chose in the proposal; that overrides the value printed in the template.

## How the templates work

Each file in `agents/` has **Fill notes** (instructions to you, never copied) and a **Template** (the fenced
block you copy and complete). Inside a template:

| Marker | Meaning |
| :--- | :--- |
| `{{PROJECT}}` | The project's name, or the plain working name agreed in the interview. |
| `{{ONE_LINE}}` | What it is, as one clause: "a booking and intake app for small physiotherapy clinics". |
| `{{FOUNDER}}` | The founder's first name if they gave it; otherwise "the founder". The templates refer to the founder as "they"; keep that unless the founder has told you their pronouns. Do not infer pronouns from a name. |
| `{{CLOUD}}` | The platform in words: "Google Cloud", "AWS". Two platforms are written as both ("Vercel and Supabase"), and any sentence that assumes one platform is reworded. |
| `{{ARCHITECT}}` | The architect agent's name: `gcp-architect`. |
| `{{INDUSTRY_EXPERT}}` | The practitioner agent's name. |
| `{{PRD}}` | Path to the requirements document. `requirements/main_prd.md` unless the project already had one. |
| `{{RULES_FILE}}` | Where the team's working rules live: `CLAUDE.md` if this skill created it, otherwise `.claude/rules/team-and-process.md`. |
| `{{CODE_DIR}}` | Where application code lives or will live. `code/` for a fresh project; for an existing one, wherever it is (for example `src/`, or "the repository root"). |
| `{{DATE}}` | Today's date, `YYYY-MM-DD`. |
| `[WRITE: …]` | Compose this passage yourself from the interview and the research, following the instruction. Replace the whole marker, brackets included. |
| `[IF x] …` | Conditional text. See below. |

Nothing in double braces or square-bracket markers may survive into a generated file. The check script in
step 7 looks for them.

### Conditional text

`[IF x]` marks text that is kept only when `x` is true. Remove the tag either way.

- `x` is usually an agent name: true when that agent is on the roster.
- `[IF standards]`: true when the team has at least one standards specialist. Where the kept text says "the
  standards specialist", replace that with the real agent name or names.
- `[IF counterview]`: true when the team has a counterview pair.
- **How far a tag reaches.** In running text, it covers from the tag to the end of that sentence, and no
  further. At the start of a bullet, a table row or a heading, it covers the whole bullet, the whole row, or
  the heading together with the section under it.
- If removing conditional text leaves an empty bullet or a dangling "and", tidy it up.
- **When you remove a sentence that handed ground to an absent agent, check who now owns that ground.** If
  another agent on the team does, say so. If nobody does (for example, no legal advisor, so nobody covers
  contracts and privacy law), write one plain line in its place: "Nobody on this team covers X; raise such
  questions with {{FOUNDER}} as needing a professional."
- Some templates mention a neighbouring role in ordinary prose ("use `marketing-expert` if the team has
  one"). Treat those the same way: name the agent if it exists, otherwise name who covers it or say nobody
  does. Never leave "if the team has one" in a generated file.
- The `[IF standards]` sentences are worded for a technical specification ("the clause", "conformance
  material"). When the specialist covers a law or a set of rules instead, reword them to fit ("the rule",
  "the regulator's own examples").

## Rules for filling them in

- **Be specific or be silent.** A `[WRITE: …]` passage with nothing project-specific to say should be one
  honest line ("No formal standard governs this; see the practitioner"), not filler.
- **Say how you know.** Anything you learned from research goes in with its source, the date, and one of
  three labels: *read* (on the primary source), *excerpt* (a search result or a tool's summary of the page)
  or *general knowledge* (not checked). The agent is told to re-check before relying on it. Never write a
  statute number, a price, a limit or a version from memory as though it were read.
- **A design decision is not a fact.** Do not write a product decision into an agent as a rule ("a price
  from an invoice never changes a cost until a person accepts it") unless the founder said it or approved
  it under "Rules I'd write into the team" in the proposal. Otherwise it goes in the requirements as an open
  question. The test: a rule about how the product behaves for its users is a product decision. A safeguard
  that only restates a hard boundary, or protects something the founder said must be protected (one
  customer never sees another's data, no real data in tests), is not, and the security, test and DevOps
  templates ask for those. When you cannot tell which it is, put it in the proposal.
- **Attribute rules honestly.** A rule the founder stated is marked "(founder, {{DATE}})". A rule you
  proposed and they approved in the proposal is marked "(agreed at set-up, {{DATE}})". Nothing else is
  presented as their ruling.
- **Refer to folders truthfully.** Files in the approved proposal, or already in the project, can be named
  as they are. Things the team will create later (`requirements/architecture.md`, `{{CODE_DIR}}`, `docs/`,
  `design/`, sub-folders of `research/`) are fine to name, with "once it exists" or "created when first
  needed" where an agent might otherwise go looking for them on day one.
- **Only name agents that are on the roster.** If a template mentions an agent you are not generating,
  rewrite the sentence around it or route to the nearest role that is. If the founder already had an agent
  under a different name doing that job, use their name.
- **Borders must agree.** If the architect's description says "not for security review (use
  `security-engineer`)", the security engineer's must not hand the same ground back. Use the borders you
  worked out when choosing the roster. When a regulatory specialist and the legal advisor are both on the
  team, the specialist owns everything inside its regime (including that regime's breach and contract
  rules) and the legal advisor owns the rest; make every agent that mentions either say the same.
- **Write in the second person, plainly.** "You are…", "Read… before…". No slogans, no capitals for
  emphasis, no "world-class". The agent is a colleague being briefed.
- **Use the founder's spelling.** The templates are written in British English. For a founder who writes
  American English, or whose customers are in the US, use American spelling throughout the generated files,
  template text included.
- **Length follows content.** A core role is usually 50 to 100 lines once filled; a specialist built from
  research may be 150 or more. Long because of knowledge worth having is fine. Long because of adjectives
  is not.
- **The founder's own words win.** If they told you a rule ("we never store card numbers", "no AI-written
  text goes to a patient unreviewed"), it goes into the relevant agents as a rule. This is how the team
  accumulates judgement over time, and the generated project instructions tell future sessions to keep
  doing it.
- **If you do not know something a template asks for** (where the company is based, how much money is in
  the bank, how the founder will charge), do not guess. Write "not yet known" in the agent and add the
  question to the requirements' open questions.

## Existing projects

When the project already has files, the set-up session leaves them alone. These rules make sure the team
you generate leaves them alone too.

- **The rules file.** If a `CLAUDE.md` exists, the team's process goes in `.claude/rules/team-and-process.md`
  and `{{RULES_FILE}}` is that path everywhere. Nothing you generate may tell a future session to add to or
  edit the founder's `CLAUDE.md`. The rules file opens by saying that where it and `CLAUDE.md` differ,
  `CLAUDE.md` wins.
- **The founder's existing rules.** Point to them; do not copy them. "Follow the rules in `CLAUDE.md`,
  especially the one about X" stays true when they edit their file. A copy goes stale.
- **An existing requirements document** stays theirs. `{{PRD}}` is its path. Everywhere a template says the
  product manager "owns" the requirements or tells an agent to update them, write instead that changes are
  proposed to {{FOUNDER}} and made only when they agree. The first "start here" prompt asks the product
  manager to compare the document with the interview and propose additions.
- **An existing agent** is kept as it is, and the rest of the team refers to it by its name. Its file will
  not contain the working rules the generated agents carry (check for an approved plan, the limits on
  spending and secrets). Those rules are in the rules file, which applies to every agent; add a line there
  saying so, and when you hand such an agent work in a generated skill, say what to give it ("give it the
  plan's path"). Tell the founder in the proposal what their agent lacks, in one line, and leave the choice
  to them.
- **Existing folders.** Look at what `docs/`, `design/`, `research/` and `experiments/` hold before telling
  the team to write there. If a folder is used for something else (the requirements live in `docs/`, say),
  either describe both uses precisely or choose a different folder for the team's output, and say which in
  the proposal.
- **Existing code and commands.** `{{CODE_DIR}}` is where the code is. The "Commands" section lists the
  commands the project already has (from its package manifest or README). Wording about "the first approved
  plan settles the stack and layout" becomes "confirms".
- **What the interview produced** (the goal, the riskiest assumptions, open questions) goes in the set-up
  notes described in `scaffolding/prd-starter.md`, since there is no starter PRD to hold it.

## Tools

Use the tool list in each template. The principle behind them: roles that build get `Write`, `Edit` and
`Bash`; roles that advise get read and web tools plus `Write` and `Edit` for their own documents; pure
reviewers (the standards specialists) are read-only and report to the main session, which keeps them honest
and keeps their findings in one place.
