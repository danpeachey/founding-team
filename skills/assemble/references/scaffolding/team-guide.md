# Template: TEAM.md, the founder's guide

**File:** `TEAM.md` at the project root.

## Fill notes

- This is the one file written for the founder to read, not for an agent. Plain words, short, friendly
  without being chatty. No jargon without a definition.
- **The example asks are the most useful part.** For every agent, write one example request that this
  founder could plausibly type this month about this product. "Ask the physiotherapy-practice-expert
  whether clinics really reschedule by phone or whether patients expect to do it themselves" teaches more
  than any description of the agent.
- Keep the paragraph about `/founding-team:kickoff` at the top of "Start here" as it is.
- The three "start here" prompts must be real and specific to the product, in the same order as the
  handover: requirements, riskiest assumption, first feature. Take the riskiest assumption from the
  requirements document you wrote (or the set-up notes, when the founder already had requirements).
- Prompt 1 depends on whose document it is. For a draft you wrote: go through it together. For a document
  the founder already had: compare it with the interview and propose additions, changing nothing until
  they agree.
- If a core role was left out at the founder's request, or the founder chose the lower-cost models, say so
  in a short "Choices made at set-up" list, under its own `##` heading just before "Changing the team".
  Name left-out roles in plain words without
  backticks.
- Folders that do not exist yet (`design/`, `docs/`, the code folder) are marked "created when first
  needed". Add or drop rows in the folder table to match what this project has.
- Do not explain how Claude Code works beyond what is needed to use the team.

## Template

````markdown
# Your team

You have a team of specialist AI agents set up for {{PROJECT}}. Each one is briefed on your project and
knows its own job. You talk to Claude as usual; Claude brings in the right specialists, or you can ask for
one by name.

You are the founder. **You decide; they advise and build.** Expect a recommendation with reasons, in plain
words. If you get jargon, say "plain words, please".

## Start here

**The quickest way from an idea to something you can see:** type `/founding-team:kickoff`. The team looks
into the open questions, builds clickable mock-ups of the product for you to react to, and drafts a
roadmap (the order to build things in). It asks before each step and stops when the roadmap is done.

Or take it one step at a time. Three things to type, in this order:

1. **Go through the requirements.** There is a first draft of your requirements document (often called a
   PRD: the written description of what you are building and why) in `{{PRD}}`.
   [WRITE: the prompt. For a draft this skill wrote: `Use the product-manager to go through the draft requirements with me, one section at a time, and ask me what is missing.` For a document the founder already had, reword the sentence above to say so and use: `Use the product-manager to compare <path> with what we discussed at set-up and propose what to add. Don't change it until I agree.`]
2. **Test the riskiest assumption before building anything.**
   [WRITE: a ready-to-type prompt naming the top assumption from the PRD, ending "Use /run-experiment to find out cheaply."]
3. **Plan the first feature.**
   [WRITE: `/plan-feature` followed by a plausible first feature for this product]

## How work gets done

**Find out → plan → build.** In that order, every time.

- **Find out.** When something is uncertain (will this work, is it allowed, do customers want it), the
  team looks it up or runs a small test first. Type `/run-experiment` and the question. You get a short
  write-up that starts with the answer in plain words.
- **Plan.** Before anything new is built, type `/plan-feature` and what you want. The team checks it from
  every angle that matters and writes a plan. Read the first two sections, "In plain words" and "Decisions
  for you". Nothing is built until you say yes.
- **Build.** The engineer builds to the plan. The testers check it. You are told plainly what works and
  what does not.

It can feel slower than just asking for the feature. It is faster overall, because the expensive mistakes
get caught while they are still a paragraph in a plan.

## Who is on the team

| Who | Ask them when… | For example |
| :--- | :--- | :--- |
[WRITE: one row per agent. "Ask them when" is one plain sentence. "For example" is a request this founder
could really type about this product, in quotes. Order: the people a founder will use most first
(product-manager, the industry specialists, business-strategist), then design, then the builders and
checkers, then the other advisors.]

To ask one directly, name it: "Ask the business-strategist whether…". To get several views at once: "Ask
the [WRITE: two relevant agents] what they each think of…".

## Where things are

| Folder | What is in it |
| :--- | :--- |
| `{{PRD}}` | What you are building and why. The team's source of truth. |
| `requirements/plans/` | One plan per feature. |
| `requirements/roadmap.md` | The order to build things in. Created by `/founding-team:kickoff`, or when first needed. |
| `research/` | What has been found out about your industry, the rules and the market, with sources. |
| `experiments/` | Small tests that answered a question. |
| `design/` | Mock-ups you can open in a browser. Created when first needed. |
| `{{CODE_DIR}}` | The product itself. [WRITE: "Created when the first plan is approved." for a fresh project; otherwise nothing.] |
| `docs/` | How to run and use the product, kept in step with the code. Created when first needed. |
| `.claude/agents/` | The team members' briefings. Plain text; you can read and edit them. `.claude` is a hidden folder; if you cannot see it, ask Claude to open a briefing for you. |
| `{{RULES_FILE}}` | The team's working rules, read by Claude at the start of every session. |

## Getting good results

- **Say what you want and why**, in your own words. The why lets the team suggest something better.
- **Ask "how do we know?"** If the answer is "we assumed", ask for an experiment.
- **Ask for the downside.** "What is the strongest argument against this?" gets you a better answer than
  "is this good?".
- **When you make a rule, say "remember that".** For example: "we never store card numbers, remember
  that". The team writes it into the right briefing so it holds in every future session. This is how the
  team gets better over time; the briefings you start with today are the thin version.
- **If a specialist gives a vague answer**, say so. Its briefing probably needs a detail about your
  business that only you know. Tell Claude, and ask it to update the agent.
- **Nothing that spends money or cannot be undone happens without your yes.** If you are ever unsure what
  you are being asked to approve, ask "what does this do, what does it cost, and how do I undo it?".

## What to check for yourself

[WRITE: three to five things, specific to this product, that the research could not confirm or that need
a human professional: for example "the domain brief's summary of the privacy rules has not been checked by
a lawyer", "the competitor prices that came from search results", "whether clinics in your area use system X". Point
to the "What I could not confirm" section of the domain brief.]

The specialists are well-read, not licensed. For legal, tax, medical or safety questions they tell you
what to ask a professional; they do not replace one.

## Changing the team

The briefings are yours. Edit them, or ask Claude to. To add a specialist or bring in advisors you skipped,
run `/founding-team:assemble` again; it adds to what you have and never replaces anything without asking.

*Set up {{DATE}}.*
````
