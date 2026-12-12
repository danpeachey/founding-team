# The roadmap: how to choose the stages, and the format

**File:** `requirements/roadmap.md`. One page if possible. It is written for the founder first and the
team second.

## What a roadmap is here

An ordered list of stages, each of which leaves the product usable by someone. It says what comes first
and why. It is not a plan: it has no designs, no tasks and no technical detail, and nothing is built from
it directly. Each stage becomes one or more `/plan-feature` runs when the founder decides to start it.

## Choosing the stages

- **Three to six stages.** Fewer than three is a single release with no order to decide. More than six is
  detail that belongs in plans, and it will be wrong by the time it is reached.
- **Each stage ends with something a named person can do** that they could not do before, in one plain
  sentence: "A receptionist can book, move and cancel an appointment." A stage that ends with "the
  database is set up" is not a stage; fold that work into the first stage that needs it.
- **Stage 1 is the smallest thing a first customer could use for real.** Take it from the journeys in the
  mock-ups the founder reacted to most strongly. Everything else has to argue its way in.
- **Order by what is learned, then by what is earned.** A stage that tests a risky assumption comes before
  one that depends on it. After that, what gets to a paying or committed customer soonest comes first.
- **What cannot be added later goes in early.** Sign-in and permissions, how personal or regulated data is
  held, an audit trail the rules require. Ask `security-engineer` and the standards specialist which of
  these apply, and put them in the first stage that touches the data.
- **Every stage names the requirement IDs it covers.** Something in the mock-ups with no requirement
  behind it gets a requirement first, through `product-manager`, or goes under "Not building yet".
- **Sizes are relative.** Small, medium or large next to the other stages. No dates and no estimates in
  days or weeks unless the founder asks for them; nobody can give honest ones before the first plan is
  written. If they ask, give a range and say what it depends on.
- **Unknowns block stages by name.** An assumption nobody has checked goes in "Still to find out", with
  the stage it blocks and the cheapest way to check it.

## The format

Replace everything in angle brackets. Leave no angle brackets in the finished file.

```markdown
# <Project>: roadmap

**Status:** Draft / Approved <date> **Written:** <date>, from the requirements, the first research and
the product-vision mock-ups. **Kept by:** `product-manager`.

This is the order to build in, not a commitment and not a plan. Each stage starts with `/plan-feature`.

## In plain words

<Five or six lines for the founder: what the first version is and who can use it, what comes after and
why in that order, and the one or two things that have to be found out first.>

## Decisions for you

<The choices only the founder can make, each as a question with a recommendation and what happens by
default: what is in the first version, which customer it is for, anything the specialists disagreed on.
Remove each one as it is decided and record it under "Decided".>

## The stages

| # | Stage | At the end of it… | Covers | Find out first | Size |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | <short name> | <who can do what, in one sentence> | <requirement IDs> | <item from the list below, or "nothing"> | <small / medium / large> |
| 2 | … | … | … | … | … |

### Stage 1: <name>

- **Why first:** <one or two sentences: what it proves or who it serves>
- **In it:** <the journeys from the mock-ups, in plain words, with a link to the board>
- **Left for later, on purpose:** <what a customer might expect here that is in a later stage, and what
  they do in the meantime>
- **Has to be in from the start:** <what security, privacy or the rules require of this stage, in plain
  words, and who said so>
- **To start it, type:** `/plan-feature <the stage in the product's words>`

<Repeat for each stage. Later stages can be shorter.>

## Still to find out

| We do not know yet… | It blocks | Cheapest way to find out | Who |
| :--- | :--- | :--- | :--- |
| <an assumption, as a question> | <stage number> | <desk research, a mock-up, a spike, five conversations> | <the team / the founder / a professional> |

## Not building yet

<What was discussed or appeared in the mock-ups and is deliberately outside these stages, one line each
with the reason. This is what stops an idea quietly entering scope later.>

## What this rests on

<Links: the mock board and its write-up in `experiments/product-vision/`, the research notes, the sections
of the requirements document. Say which stages rest on something checked and which on a guess.>

## Where the specialists disagreed

<Each disagreement about order or scope: both positions in a sentence each, the recommendation, and what
the founder decided. "None" if so.>

## Decided

- <date>: <each decision the founder made while this was drafted, in their words where possible>

## Change log

- <date>: first draft.
```

## Keeping it true

The roadmap is revised, not replaced: when a stage is finished, an experiment changes the order or the
founder changes their mind, `product-manager` updates the file and adds a line to the change log. A change
to an approved roadmap is the founder's decision; show it as before and after and wait for their yes.
