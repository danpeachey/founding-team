# Your team

You have a team of specialist AI agents set up for Clinic Booking. Each one is briefed on your project and
knows its own job. You talk to Claude as usual; Claude brings in the right specialists, or you can ask for
one by name.

("Clinic Booking" is a working name, because the product does not have one yet. Renaming it later is a
find-and-replace.)

You are the founder. **You decide; they advise and build.** Expect a recommendation with reasons, in plain
words. If you get jargon, say "plain words, please".

## Start here

**The quickest way from an idea to something you can see:** type `/founding-team:kickoff`. The team looks
into the open questions, builds clickable mock-ups of the product for you to react to, and drafts a
roadmap (the order to build things in). It asks before each step and stops when the roadmap is done.

Or take it one step at a time. Three things to type, in this order:

1. **Go through the requirements.** There is a first draft of your requirements document (often called a
   PRD: the written description of what you are building and why) in `requirements/main_prd.md`. It is
   built from one conversation, so it has more open questions than answers. Type:

   `Use the product-manager to go through the draft requirements with me, one section at a time, and ask me what is missing.`

2. **Test the riskiest assumption before building anything.** The products a clinic could buy today
   already include booking, intake forms and reminders. Type:

   `We are assuming a small PT clinic will pay a monthly subscription for booking, intake and reminders when the all-in-one tools it could buy (Jane, PtEverywhere, WebPT) already include them. Use /run-experiment to find out cheaply.`

3. **Plan the first feature.** Type:

   `/plan-feature let a new patient fill in their intake forms on their phone before their evaluation`

## How work gets done

**Find out → plan → build.** In that order, every time.

- **Find out.** When something is uncertain (will this work, is it allowed, do clinics want it), the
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
| `product-manager` | You have an idea and want it written down clearly enough to build and test. | "Write up what 'a patient can book a run of visits' should mean, and tell me what I need to decide." |
| `physical-therapy-practice-expert` | You want to check that a feature matches how a front desk really works. It holds what you told us; correct it whenever it is wrong. | "Would a front desk trust a 'forms completed' mark, or would they still check the packet at the window?" |
| `hipaa-compliance-expert` | Anything touches patient information and you want to know what the privacy law, HIPAA, requires. It is not a lawyer. | "What do I need in place before the first clinic puts a real patient into this? Give me the list in order." |
| `business-strategist` | You face a judgment call: who it is for, what to build first, what to charge. | "Should this sit beside a clinic's records system or replace its scheduling? What does each choice do to the price?" |
| `ui-ux-designer` | You want to see a screen before it is built. | "Mock up the intake form on a phone for a new patient the night before their eval, so I can click through it." |
| `aws-architect` | You want to know which AWS services the product should use and what they cost. | "What will this cost a month on AWS with ten clinics, once my credits run out?" |
| `software-engineer` | A plan is approved and it is time to build. | "Build the first step of the approved intake plan and show me what works." |
| `security-engineer` | Something touches sign-in, patient information or messages sent in a clinic's name. | "A patient opens their intake form from a link in a text. What stops someone else opening it?" |
| `test-engineer` | You want checks that keep running, so things that worked keep working. | "What automated checks make sure a reminder never goes to a patient who replied STOP?" |
| `qa-engineer` | A feature is said to be finished and you want to know if it really is. | "Try the intake form as a new patient on a phone and tell me plainly: ready or not?" |
| `devops-engineer` | It is time to get the product running on the internet, or you are worried about the bill. | "Set out what a spending alarm on my AWS account would do and cost, and wait for my yes." |
| `sales-advisor` | You are about to talk to a clinic. | "I'm calling three clinic owners I know this week. What should I ask, and what should I not say?" |
| `marketing-expert` | You need to describe the product, or to name it. | "Give me one sentence a clinic owner would understand between patients, and the version you rejected." |
| `legal-privacy-advisor` | A plan, a text message or a web page might carry legal risk, apart from HIPAA. It is not a lawyer. | "Here is the reminder text I want to send. Does it fit the texting rules, and what should I ask a lawyer?" |
| `finance-advisor` | You want numbers: running cost, what a clinic is worth, how long the money lasts. It is not an accountant. | "At $99 a clinic a month, what do 50 clinics bring in, and what is left after text messages and AWS?" |

To ask one directly, name it: "Ask the business-strategist whether…". To get several views at once: "Ask
the physical-therapy-practice-expert and the business-strategist what they each think of…".

## Where things are

| Folder | What is in it |
| :--- | :--- |
| `requirements/main_prd.md` | What you are building and why. The team's source of truth. |
| `requirements/plans/` | One plan per feature. |
| `requirements/roadmap.md` | The order to build things in. Created by `/founding-team:kickoff`, or when first needed. |
| `research/` | What has been found out about your industry, the rules and the market, with sources. |
| `experiments/` | Small tests that answered a question. |
| `design/` | Mock-ups you can open in a browser. Created when first needed. |
| `.claude/agents/` | The team members' briefings. Plain text; you can read and edit them. `.claude` is a hidden folder; if you cannot see it, ask Claude to open a briefing for you. |
| `CLAUDE.md` | The team's working rules, read by Claude at the start of every session. |

## Getting good results

- **Say what you want and why**, in your own words. The why lets the team suggest something better.
- **Ask "how do we know?"** If the answer is "we assumed", ask for an experiment.
- **Ask for the downside.** "What is the strongest argument against this?" gets you a better answer than
  "is this good?".
- **When you make a rule, say "remember that".** For example: "a late cancel is anything inside 24 hours,
  remember that". The team writes it into the right briefing so it holds in every future session. This is
  how the team gets better over time; the briefings you start with today are the thin version.
- **If a specialist gives a vague answer**, say so. Its briefing probably needs a detail about your
  business that only you know. Tell Claude, and ask it to update the agent.
- **Nothing that spends money or cannot be undone happens without your yes.** If you are ever unsure what
  you are being asked to approve, ask "what does this do, what does it cost, and how do I undo it?".

## What to check for yourself

The full list is the last section, "What I could not confirm", of
`research/2026-12-06-domain-brief.md`. The ones that matter most:

1. **What HIPAA means for your company needs a real lawyer.** The team read the regulation's text and
   concluded that your company will be what the law calls a "business associate" of each clinic, needing
   a signed agreement with every clinic and with AWS. That reading has not been checked by a lawyer. An
   hour with one who works with healthcare software companies is the first professional fee worth paying.
   Nothing real about a patient should go into the product before then.
2. **The government's own plain-language HIPAA guidance could not be opened.** The Department of Health
   and Human Services website refused automated access on 2026-12-06, so the team has not read its pages
   on software vendors, cloud services and appointment reminders. Open
   `https://www.hhs.gov/hipaa/for-professionals/` in your browser and paste what you find to the
   hipaa-compliance-expert.
3. **Whether your reminder texts fit the texting rules.** The federal rule was read; a court decision
   that may weaken it, and any state rules, were not. Ask a lawyer before the first real text goes out.
   Registering to send texts takes weeks, so ask the team to start that early.
4. **How other clinics work.** Most of what the physical-therapy-practice-expert knows is what you told
   us about one clinic, plus general knowledge that nobody checked. Talk to three people who run a front
   desk at other clinics, and to three clinic owners about how they choose software, and tell the team
   what they say.
5. **The numbers.** Competitors' prices were read on their own pricing pages on 2026-12-06 and will
   change. The size of the market came from search results that disagree with each other. No AWS price
   was read, so there is no running-cost estimate yet.

The specialists are well-read, not licensed. For legal, tax, medical or safety questions they tell you
what to ask a professional; they do not replace one.

## Choices made at set-up

- **Models.** Claude comes in a stronger, slower, more expensive version and a faster, cheaper one. The
  roles where a wrong call is costly (the AWS design, security, HIPAA, legal risk and business strategy)
  use the stronger one; the rest use the faster one. When the team plans a feature, every specialist it
  consults uses the stronger one for that plan. Say "lower cost" at any time and Claude will change it.
- **Left out for now:** a technical writer (nobody outside the company builds on the product yet), a
  separate specialist for the texting rules (the legal advisor covers them), an AI reviewer (the AI
  summary is a "later, maybe"), and a specialist in connecting to clinics' records systems (you have not
  asked for that yet). Any of them can be added later.
- **The technology is provisional.** It is listed in `CLAUDE.md` and confirmed or changed by the first
  plan. Nothing has been installed and no AWS account has been touched.

## Changing the team

The briefings are yours. Edit them, or ask Claude to. To add a specialist or bring in advisors you skipped,
run `/founding-team:assemble` again; it adds to what you have and never replaces anything without asking.

*Set up 2026-12-06.*
