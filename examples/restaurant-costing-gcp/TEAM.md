# Your team

You have a team of specialist AI agents set up for PrepLedger. Each one is briefed on your project and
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
   PRD: the written description of what you are building and why) in `requirements/main_prd.md`. It was
   written from one conversation, so it has more questions in it than answers. Type:

   `Use the product-manager to go through the draft requirements with me, one section at a time, and ask me what is missing.`

2. **Test the riskiest assumption before building anything.** Type:

   `We are assuming a chef will keep getting supplier prices off invoices and into PrepLedger every week, when the invoice turns up days after the delivery as a PDF or a bit of paper. If that's wrong, the GP figures go stale and it's the old spreadsheet again. Use /run-experiment to find out cheaply.`

3. **Plan the first feature.** Type:

   `/plan-feature a chef enters one recipe with its ingredients and sees what the dish costs and its GP, even when some prices are missing`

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
| `product-manager` | You have an idea and want it written down clearly enough to build and test. | "Ask the product-manager to write up 'flag a dish when a price rise has wrecked it' and tell me what I need to decide." |
| `restaurant-kitchen-expert` | You want a second chef's eye on whether something fits how a kitchen really runs. It was briefed from what you said, so correct it when it is wrong. | "Ask the restaurant-kitchen-expert what happens to this price-entry screen on a morning when the invoice has forty lines and half of them are substitutions." |
| `allergen-information-expert` | Anything touches allergens: what the matrix must show, how to name an allergen, what the product may say. It reads the regulator's pages each time. It is not a lawyer. | "Ask the allergen-information-expert whether a printed matrix needs to name which nut, or whether 'nuts' is enough, and to quote where it says so." |
| `business-strategist` | You are weighing a judgement call: price, who to sell to first, whether a feature is worth it. | "Ask the business-strategist whether £30 a month holds up against FoodCore's prices, and what I should show ten owners I know to find out." |
| `ui-ux-designer` | You want to see a screen or a printout before it is built. | "Ask the ui-ux-designer for a mock-up of the allergen matrix printout that shows clearly which dishes are not yet confirmed." |
| `gcp-architect` | You want to know what something will cost to run on Google Cloud, or which service to use. | "Ask the gcp-architect what the monthly bill looks like with 10 restaurants and with 200, and what the biggest cost is." |
| `software-engineer` | A plan is approved and it is time to build. | "Use the software-engineer to build the approved recipe-entry plan." |
| `security-engineer` | Anything involves sign-in, who can see what, or keeping one restaurant's prices from another. | "Ask the security-engineer how we make sure a chef who leaves can't still open the recipes." |
| `test-engineer` | You want to be sure something that works today still works after the next change. | "Ask the test-engineer what tests make sure a butter price rise reaches every dish with butter in it." |
| `qa-engineer` | Something is finished and you want to know if it is really ready. | "Ask the qa-engineer to try recipe entry the way a chef would on a tablet and tell me if it's ready." |
| `devops-engineer` | It is time to put something on the internet, or you are worried about the bill. | "Ask the devops-engineer to explain what spending alerts we'd set up on Google Cloud before anything is switched on, and whether they actually stop the spending." |

To ask one directly, name it: "Ask the business-strategist whether…". To get several views at once: "Ask
the restaurant-kitchen-expert and the allergen-information-expert what they each think of…".

## Where things are

| Folder | What is in it |
| :--- | :--- |
| `requirements/main_prd.md` | What you are building and why. The team's source of truth. |
| `requirements/plans/` | One plan per feature. |
| `requirements/roadmap.md` | The order to build things in. Created by `/founding-team:kickoff`, or when first needed. |
| `research/` | What has been found out about your industry, the rules and the market, with sources. |
| `experiments/` | Small tests that answered a question. |
| `design/` | Mock-ups you can open in a browser. Created when first needed. |
| `code/` | The product itself. Created when the first plan is approved. |
| `docs/` | Instructions for running and using the product. Created when first needed. |
| `.claude/agents/` | The team members' briefings. Plain text; you can read and edit them. `.claude` is a hidden folder; if you cannot see it, ask Claude to open a briefing for you. |
| `CLAUDE.md` | The team's working rules, read by Claude at the start of every session. |

## Getting good results

- **Say what you want and why**, in your own words. The why lets the team suggest something better.
- **Ask "how do we know?"** If the answer is "we assumed", ask for an experiment.
- **Ask for the downside.** "What is the strongest argument against this?" gets you a better answer than
  "is this good?".
- **When you make a rule, say "remember that".** For example: "GP is always worked out on the price
  without VAT, remember that". The team writes it into the right briefing so it holds in every future
  session. This is how the team gets better over time; the briefings you start with today are the thin
  version.
- **If a specialist gives a vague answer**, say so. Its briefing probably needs a detail about your
  business that only you know. Tell Claude, and ask it to update the agent.
- **Nothing that spends money or cannot be undone happens without your yes.** If you are ever unsure what
  you are being asked to approve, ask "what does this do, what does it cost, and how do I undo it?".

## What to check for yourself

The full list is in `research/2026-12-06-domain-brief.md`, under "What I could not confirm". The ones that
matter most:

1. **See a solicitor before the first paying restaurant.** Nobody on this team covers where you stand if a
   matrix printed from PrepLedger is wrong and someone is hurt, what your terms with restaurants should
   say, or what data protection law asks of you. The specialists will help you write the questions.
2. **The allergen rules are flagged to change.** The Food Standards Agency's guidance said on 23 November
   2026 that it "will change" after a UK-EU agreement. Nobody could tell you today what changes. Before the
   matrix is built, ask the allergen-information-expert to read the current pages again. Its detailed
   source, the FSA's technical guidance, was not read at set-up.
3. **Scotland is different.** It has its own food regulator and a free allergen tool for restaurants. You
   have not yet said which part of the UK comes first.
4. **Competitors were read about, not tried.** FoodCore's, MarketMan's and Access's pages were read today;
   the other prices came from listing sites. Nobody opened any of them. A free trial of FoodCore would
   tell you in an evening whether it already does what you want to build.
5. **The running cost is an estimate.** "A few pounds a month or less at the start" comes from Google's
   free allowances, not from a worked-out bill. The first plan must give you a real figure. And tell the
   team what monthly figure you are comfortable with; you have not set one.
6. **The name.** Nobody has checked that PrepLedger is free to use.

The specialists are well-read, not licensed. For legal, tax, medical or safety questions they tell you
what to ask a professional; they do not replace one.

## Choices made at set-up

- **Every agent runs on the faster, cheaper version of Claude**, because you said to keep costs down. The
  one to watch is the allergen specialist: a wrong answer there could hurt a person. On anything that
  decides what a printed matrix shows or what PrepLedger claims, say "double-check that" and have the
  answer confirmed against the regulator's page. To change it, say "put the allergen specialist on the
  stronger model".
- **Build team only.** A legal and privacy advisor was recommended, because a mistake in this product could
  hurt someone, and you said not for now. Sales, marketing and finance advisors were not added either; the
  business strategist covers the basics of each. Any of them can be added later.
- **The technology is provisional.** Google Cloud is your choice. The rest was a recommendation you
  accepted for now; the first plan confirms or changes it.

## Changing the team

The briefings are yours. Edit them, or ask Claude to. To add a specialist or bring in advisors you skipped,
run `/founding-team:assemble` again; it adds to what you have and never replaces anything without asking.

*Set up 2026-12-06.*
