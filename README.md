# founding-team

A Claude Code plugin that sets up a team of specialist AI agents for your project, and the working habit
that makes them useful: **find out, then plan, then build.**

You run one command. It asks what you are building, researches your industry, and shows you the team it
proposes. When you say yes, it writes the team into your project folder. It writes no application code and
touches nothing that is already there.

Then, if you want, it carries on with that team: first research, clickable mock-ups of your product, and a
roadmap. You go from an idea to something you can open and click, and an order to build it in.

It is made for founders, including founders who are not engineers.

## What you get

- **A team of 10 to 16 specialist agents**, each briefed on your project:
  - a product manager, a product designer, a software engineer, a security engineer, a test engineer, a QA
    engineer and a DevOps engineer;
  - an architect for the specific cloud you chose (a `gcp-architect`, an `aws-architect`, an
    `azure-architect`), not a generic one;
  - one or more specialists in **your industry and the rules that govern it**, built from research done
    during set-up. A clinic booking app gets someone who knows how a clinic's front desk runs and someone
    who knows the health-privacy rules. A restaurant tool gets someone who knows kitchens and someone who
    knows allergen law;
  - a business strategist to weigh in on judgement calls;
  - if you want them: advisors for sales, marketing, legal and privacy, and finance.
- **`/plan-feature`**: before anything new is built, the right specialists look at it, the unknowns get
  settled, and you get a plan with a plain-words summary and a list of the decisions that are yours.
  Nothing is built until you say yes.
- **`/run-experiment`**: when something is uncertain, the team looks it up or runs a small, throwaway test
  and writes down the answer, before anyone plans around a guess.
- **`/founding-team:kickoff`**: the first piece of real work with the team, offered as soon as it is set
  up. Research into your open questions, clickable mock-ups of the whole product, then a one-page roadmap.
  It asks before each step and stops there.
- **The scaffolding that holds it together**: project instructions for Claude (`CLAUDE.md`), a first draft
  of your requirements, folders for plans, research and experiments, and `TEAM.md`, a short guide written
  for you.

## Install

You need [Claude Code](https://claude.com/claude-code). Open it in your project folder (an empty folder is
fine) and type:

```
/plugin marketplace add danpeachey/founding-team
/plugin install founding-team@founding-team
```

Then run it:

```
/founding-team:assemble
```

If the command is not offered straight after installing, restart Claude Code once.

To get a newer version later, run these two in a terminal, then restart Claude Code:

```
claude plugin marketplace update founding-team
claude plugin update founding-team@founding-team
```

Updates are not picked up automatically unless you turn that on for this marketplace under `/plugin`.

## What happens when you run it

1. **It reads your folder**, so it does not ask what it could have read.
2. **It asks you a few questions** in plain language:
   - What are you building, who is it for, and what would success look like in a year?
   - Which industry (only if it is not obvious)?
   - Where are your first customers?
   - Which cloud: Google Cloud, AWS, Azure, something else, or "recommend one"?
   - Do you already have a technology preference? (Most people do not. If you have code, it uses what is
     there.)
   - Build team only, or business advisors too?
3. **It researches your industry**: how the work is really done, which laws and standards apply, who buys
   and what already exists. It keeps the sources, and says which facts it read at the source and which it
   could not confirm.
4. **It shows you a proposal**: the team and why each member is on it, the technology it recommends in
   plain words, the rules it would build in, and the list of files it would create. You can change
   anything.
5. **Only when you say go, it writes the files**, checks them, and tells you what to type next.
6. **It offers to carry on** to the kickoff, described next. You can say no and come back to it later.

Allow fifteen to twenty minutes for the set-up, most of it the research.

## From an idea to a proof of concept and a plan

With the team in place, `/founding-team:kickoff` takes you through three steps. Each is offered, and you
can skip one or stop after any of them.

1. **First research.** The team picks the open questions that reading can answer, shows you the list, and
   then looks into them. You get a short dated note for each, starting with the answer in plain words.
2. **Mock-ups.** The designer builds pages you open in your browser and click through, with made-up data,
   covering the three to five journeys that carry your idea. Nothing works behind them. Your industry
   specialist checks them before you see them, and you get two rounds of changes. This is the cheapest
   moment to find out that the picture in your head and the one on the screen are different.
3. **A roadmap.** The team works out the order to build in: three to six stages, each ending with
   something a real person can do, and a list of what still has to be found out. You approve it.

Then it stops. No product code has been written and nothing outside your project folder has been touched.
What to build, and when, is your call
from there, one feature at a time with `/plan-feature`.

If you closed Claude Code after the set-up, type `/founding-team:kickoff` to pick this up.

## What it creates

```
your-project/
├── CLAUDE.md                      working rules Claude reads every session
├── TEAM.md                        your guide to the team (read this one)
├── .claude/
│   ├── agents/                    one briefing per team member
│   │   ├── product-manager.md
│   │   ├── aws-architect.md       (named for your cloud)
│   │   ├── <your-industry>-expert.md
│   │   └── …
│   └── skills/
│       ├── plan-feature/SKILL.md
│       └── run-experiment/SKILL.md
├── requirements/
│   ├── main_prd.md                first draft of what you are building
│   └── plans/                     one plan per feature
├── research/
│   └── <date>-domain-brief.md     what was found out about your industry, with sources
└── experiments/                   small tests that answer a question
```

The kickoff adds its research notes to `research/`, the mock-ups to `design/product-vision/` with their
write-up in `experiments/product-vision/`, and `requirements/roadmap.md`.

Every file is plain text. Read them, edit them, make them yours.

## It will not break what you have

- **You see the full proposal before anything is written.**
- **Nothing that exists is deleted, overwritten, moved or renamed** unless you say so about that specific
  file. If you already have a `CLAUDE.md`, it is left alone and the team's rules go in a separate file. If
  you already have an agent with the same name, yours is kept.
- **It writes no application code**, installs nothing, and touches no cloud account.
- You can run it again later to add specialists or advisors. It adds to what is there.

The generated team carries the same caution forward: its rules say that nothing which costs money or
cannot be undone happens without your explicit yes.

## Your first day with the team

The quickest start is the kickoff above. If you would rather take it one step at a time, type these, in
this order:

1. `Use the product-manager to go through the draft requirements with me, one section at a time, and ask me what is missing.`
2. `What is the riskiest assumption in this project? Use /run-experiment to test it cheaply.`
3. `/plan-feature <the first thing you want built>`

`TEAM.md` in your project has versions of these written for your product, and an example question for
every member of the team.

## Why it is built this way

This is the set-up I use on my own projects. Four things do most of the work.

**1. Specialists who read before they answer.** A generic "you are a senior engineer" agent adds little.
An agent is useful when it knows what is at stake in *your* project, which files to read first, what the
rules are, and where its job stops and a colleague's begins. Every agent here is written that way, and the
industry specialists are built from research with sources you can check.

**2. Evidence before plans.** The most expensive mistakes start as a guess nobody wrote down. Before
planning, the team lists what the plan depends on and asks of each item: *how do we know?* Anything that is
a guess gets looked up, or tested with something small and disposable, first. This applies to business
questions as much as technical ones. "Will anyone pay for this?" is cheaper to answer with five
conversations than with a finished feature.

**3. A plan is a gate, not a formality.** A feature is not built until there is a written plan, the
specialists it touches have weighed in, and you have said yes. Catching a problem while it is a paragraph in
a plan costs minutes. Catching it in finished code costs weeks.

**4. You decide.** The team brings one recommendation with its reasons and its downside, and puts the
decisions that are yours in front of you in plain words. When specialists disagree, you see both views
instead of a blend of the two.

And one thing to expect: **the team you get on day one is the thin version.** It gets good as you use it.
When you make a ruling ("we never store card numbers"), say "remember that", and it is written into the
right agent's briefing with the date. After a few weeks the briefings hold dozens of decisions that are
specific to your business, and that is where most of the value ends up.

## Examples

Two complete outputs, each from running the plugin against a made-up founder: first the set-up, then the
kickoff six days later, with the founder's side of the conversation played by the author's Claude session.
Each folder holds what the plugin wrote, plus two files that were added for this repository: `PROPOSAL.md`,
which is what the founder was shown before the team was created and what they were told at the end of the
set-up, and `USAGE.md`, which is how long the runs took and how much Claude usage they needed. The products
and founders are fictional.

The set-up files were not rewritten afterwards, apart from a handful of single-word corrections and four
short additions made when the kickoff was added to the templates (the kickoff paragraph and roadmap row
in `TEAM.md`, and the roadmap lines in `CLAUDE.md`, `product-manager` and `plan-feature`). The kickoff also
updated the status and decisions in each `CLAUDE.md`, as it does for any project. The kickoff files are as
the run left them, including one round of changes to the mock-ups that the founder asked
for. To see the mock-ups, download the folder and open `design/product-vision/index.html`.

| Example | Founder asked for | Look at |
| :--- | :--- | :--- |
| [`examples/clinic-booking-aws`](examples/clinic-booking-aws) | Booking and intake for small US physical therapy clinics, on AWS, with all the business advisors | [the proposal](examples/clinic-booking-aws/PROPOSAL.md), [the team guide](examples/clinic-booking-aws/TEAM.md), [the agents](examples/clinic-booking-aws/.claude/agents), [the mock-up write-up](examples/clinic-booking-aws/experiments/product-vision/README.md), [the roadmap](examples/clinic-booking-aws/requirements/roadmap.md), [what it used](examples/clinic-booking-aws/USAGE.md) |
| [`examples/restaurant-costing-gcp`](examples/restaurant-costing-gcp) | Recipe costing and allergen tracking for UK independent restaurants, on Google Cloud, build team only | [the proposal](examples/restaurant-costing-gcp/PROPOSAL.md), [the team guide](examples/restaurant-costing-gcp/TEAM.md), [the plan-feature skill](examples/restaurant-costing-gcp/.claude/skills/plan-feature/SKILL.md), [the mock-up write-up](examples/restaurant-costing-gcp/experiments/product-vision/README.md), [the roadmap](examples/restaurant-costing-gcp/requirements/roadmap.md), [what it used](examples/restaurant-costing-gcp/USAGE.md) |

The research in the examples was done on the date shown in each file and has not been reviewed by a
professional. Treat it as an illustration of the output, not as advice about either industry.

## Questions

**Do I need to be technical?**
No. The interview is in plain language, every plan starts with a plain-words summary, and the team is
told to define terms and lead with a recommendation. You do need to be willing to read a one-page plan and
make decisions.

**What does it cost?**
The plugin is free. You pay for your own Claude usage. By default the roles where a wrong call is
expensive (architecture, security, standards, legal, strategy) use the stronger model and the rest use a
faster one. In the proposal you can say "lower cost" to put the whole team on the faster model. Planning
with several specialists uses more than a single chat; it is still far cheaper than building the wrong
thing.

For a sense of scale: the two examples took about an hour and a half each for the set-up and the kickoff
together, and would have cost about $36 and $32 at Anthropic's published API prices. On a subscription the
same usage counts against your plan's limits instead. Each example has a page with the full breakdown, and
what it suggests about which model and effort level to run on:
[clinic booking](examples/clinic-booking-aws/USAGE.md),
[restaurant costing](examples/restaurant-costing-gcp/USAGE.md).

**Can I trust what the specialists say about law and regulation?**
Treat them as well-read colleagues, not licensed professionals. The legal and compliance agents are
written to say so, to cite what they read, and to produce the exact question to take to a lawyer or
auditor. `TEAM.md` lists what the set-up research could not confirm.

**I already have a project with code. Is it safe to run?**
Yes. It reads what is there, treats your existing stack as the answer, fits the team around your files,
and replaces nothing without your say-so for that file.

**Can I change the team afterwards?**
Yes. The agents are text files in `.claude/agents/`. Edit them, delete the ones you do not use, or run
`/founding-team:assemble` again to add more.

**Do I have to do the kickoff?**
No. The team, `/plan-feature` and `/run-experiment` work without it. It is there because the hardest
moment with a new team is knowing what to ask it first.

**Does it work outside Claude Code?**
Not at present. It relies on Claude Code's subagents and skills.

**It proposed a specialist I do not need / missed one I do.**
Say so when you see the proposal. Nothing has been written at that point.

## How the plugin is put together

For anyone who wants to adapt it:

```
.claude-plugin/              plugin and marketplace manifests
skills/assemble/
├── SKILL.md                 the eight steps
├── references/
│   ├── interview.md         the questions and how to recommend a cloud and a stack
│   ├── roster.md            how the team is chosen; the research brief
│   ├── proposal.md          the proposal format and the rules for writing safely
│   ├── agent-anatomy.md     what makes a generated agent worth having
│   ├── agents/              one template per role
│   ├── skills/              templates for plan-feature and run-experiment
│   └── scaffolding/         templates for CLAUDE.md, the PRD, TEAM.md and folder READMEs
└── scripts/team-files.sh    read-only checks: what exists, and what was left unfilled
skills/kickoff/
├── SKILL.md                 the three stages: research, mock-ups, roadmap
└── references/roadmap.md    how the stages are chosen, and the roadmap format
examples/                    two generated outputs
```

To change what every generated team looks like, edit the templates under `references/`. Issues and pull
requests are welcome.

## Licence

MIT. See [LICENSE](LICENSE).

The files the plugin writes into your project are yours. Use, change and share them however you like, with
no attribution needed.
