## Proposed team for Clinic Booking

(The product has no name yet, so I'm using "Clinic Booking" as a plain working name. It is not a brand; renaming later is a find-and-replace.)

**What I understood:** You are building an online booking and intake app for small independent physical therapy clinics in the US (one to five therapists). Patients book online, fill in intake forms on their phone before the visit, and get reminders so they show up. The goal is 50 paying clinics a year from now. It will run on AWS (you have AWS credits), nothing is built yet, and there is no technology preference, so I recommend one below. Later, maybe, AI summarizes the intake form for the therapist.

**What I found out** (2026-12-06):

- **The US health-privacy law, HIPAA, applies to your company directly, not just to the clinics.** A company that handles patient information on a clinic's behalf is what the law calls a "business associate". In practice that means three things from day one: every clinic needs a signed agreement with you (a "business associate agreement") before it puts real patient information in the product; you need the same kind of agreement with AWS, which AWS offers as a standard document; and patient information may only sit in the AWS services on AWS's published HIPAA list. I read the regulation's text and AWS's pages today. I could not open the government's own plain-language guidance pages (the site refused automated access), so those points still need a human check.
- **Reminder texts have their own federal rules** (the FCC's robocall and texting rules, usually called the TCPA). Appointment reminders from a healthcare provider get an exemption, with conditions: short messages, a limit on how many per day and week, no billing content, and an easy way to opt out. A rule change on opt-outs took effect on November 25, 2026. I read both today. Separately, the phone carriers make every business register before it can send texts, and AWS's own page says the steps can take several weeks, so this has to start well before launch.
- **How the work is really done comes mostly from you**, and it changes the product: booking is a run of visits (twice a week for six to eight weeks), not one appointment; no-shows cluster around the third or fourth visit; and the visits an insurer authorized run out without anyone noticing. Research backs the size of the no-show problem: one large US study (828 clinics) found 73% of patients missed at least one appointment in a course of care (read today, in the study's abstract).
- **The market already has all-in-one tools that include booking, intake and reminders**: Jane (plans at $59, $79 and $99 a month), PtEverywhere ($49, $149 and $199 a month, plus per-therapist seats) and WebPT ("from $79/mo – $249/mo per provider"). I read those prices on each company's own pricing page today. So the biggest unknown is not whether this can be built. It is whether a small clinic will pay for a front-desk tool on top of, or instead of, the records system it already has.
- **Two AWS facts changed what I'd recommend.** The AWS service most often suggested for a small web app (App Runner) is closed to new customers and is not on the HIPAA list, and the list names only "AWS Amplify Console", so I could not tell whether AWS's newer all-in-one Amplify offering (with its own database and sign-in) is covered. The recommendation below avoids both for anything that touches patient information.

**The serious point, in plain words: no real patient information goes anywhere near this product until the agreement with AWS is in place and a real lawyer has looked at the agreement you will offer clinics.** The team can build and test everything with made-up patients until then.

### The team

| Agent | What they do for you | Why on this project | Model |
| :--- | :--- | :--- | :--- |
| `product-manager` | Turns your ideas into a clear, written list of what to build, with a test for each item | Nothing is built yet, so the written requirements are the only stable thing the team has | faster |
| `physical-therapy-practice-expert` | Keeps the product true to how a PT clinic's front desk really runs | Holds what you told me (evals, plans of care, runs of visits, authorizations, no-shows versus late cancels) so every feature is checked against it | faster |
| `hipaa-compliance-expert` | Knows the health-privacy rules in depth and checks plans and finished work against them | Your company is a business associate; getting this wrong loses a clinic's trust or the sale | stronger |
| `ui-ux-designer` | Designs the screens and makes mock-ups you can click | A patient on a phone with two minutes and a front-desk person mid-phone-call both have to get it right first time | faster |
| `aws-architect` | Decides which AWS services to build on and what they cost | Only some AWS services may hold patient information; picking wrong means a rebuild | stronger |
| `software-engineer` | Writes the code, to an approved plan | Nothing gets built without one | faster |
| `security-engineer` | Looks at every plan and sensitive change the way an attacker would | Intake forms hold health history and insurance details; a leak is reported to the clinic and its patients | stronger |
| `test-engineer` | Writes automated checks that run on every change | A double-booked slot or a reminder sent to the wrong person must never slip back in | faster |
| `qa-engineer` | Uses each finished feature as a patient or front-desk person would and says plainly if it is ready | "The tests pass" is not the same as "a patient finished the form on their phone" | faster |
| `devops-engineer` | Gets the product from a laptop to running on the internet, with cost alerts | Credits run out; you need a budget alarm before the first real resource exists | faster |
| `business-strategist` | Weighs in on judgment calls: who it is for, what first, pricing, what to say no to | The price is not set and the market has bundled competitors | stronger |
| `sales-advisor` | Helps you find and talk to the first clinics | You are the whole sales team, and 50 clinics is the goal | faster |
| `marketing-expert` | Works out how to describe the product so clinic owners get it in one sentence | You know the front desk's words; the website has to use them | faster |
| `legal-privacy-advisor` | Spots legal risk early and writes the exact question for a lawyer | Texting rules, your terms with clinics, state privacy laws, and AI on patients' answers later | stronger |
| `finance-advisor` | Keeps you clear on running cost, what a clinic is worth, and how long the money lasts | You plan to raise a small pre-seed round and the price is not set | faster |

That is fifteen agents.

- `physical-therapy-practice-expert` knows what a general engineer would not: that the first visit is an "evaluation", that the "plan of care" is the course of visits, that a no-show and a late cancel are different things, and that an insurer's authorized visits quietly run out.
- `hipaa-compliance-expert` knows what the rule requires of a company in your position (the agreements, the safeguards, what to do after a breach, and by when), and reads the current text every time instead of recalling it.
- Rules without their own specialist: the texting and calling rules, state privacy laws and the terms you offer clinics belong to `legal-privacy-advisor`. Medicare's and insurers' rules about plans of care and authorized visits belong to `physical-therapy-practice-expert`, because the product tracks them but does not bill. Security questionnaires that clinics or investors send belong to `security-engineer`. The future AI summary is shared between `security-engineer`, `hipaa-compliance-expert` and `legal-privacy-advisor` until AI becomes a central part of the product.
- Considered and left out: a technical writer (no outside developers use the product yet; the designer covers the words on screens), a separate specialist for texting rules (the legal advisor covers them), an AI reviewer (AI is a later, small part), and a specialist in connecting to clinics' records systems (you have not said you want that yet; it is an open question in the requirements).

**About the "Model" column.** Claude comes in a stronger, slower, more expensive version and a faster, cheaper one. I've put the roles where a wrong call is costly (the AWS design, security, the privacy rules, legal risk and business strategy) on the stronger one and the rest on the faster one. When the team plans a feature, it asks every specialist it consults to use the stronger one for that plan, because a plan is the cheap place to catch an expensive mistake. If you'd rather keep costs down, say "lower cost" and I'll put everyone on the faster one. If you'd rather the team simply used whichever version you are running, say "follow my session".

### The technology (provisional)

- **The app people see:** a website that works well on a phone, with nothing to install (built with TypeScript, React and Next.js), because patients will arrive from a link in a text message and will not install an app for a clinic visit. The front desk uses the same site on the desk computer.
- **The part behind it that does the work:** code in the same language (TypeScript), run on AWS's pay-only-when-used service (AWS Lambda), because it costs close to nothing when nobody is booking and there is no server for anyone to look after.
- **Where the data lives:** a standard database (PostgreSQL, on Amazon Aurora's serverless option, which can pause itself when idle), with signed forms and uploads kept in AWS's file storage (Amazon S3).
- **Sign-in:** AWS's sign-in service (Amazon Cognito) for clinic staff. How patients get in without a password to remember is a decision for the first plan.
- **Texts and emails:** AWS's messaging services (AWS End User Messaging for two-way texts, Amazon SES for email), sent on a schedule (Amazon EventBridge Scheduler).
- **Running it:** all on AWS, in one US region, with the set-up described in files so it can be rebuilt and reviewed. Every service above is on AWS's HIPAA list as I read it today, except that I could not confirm the scheduler by name. I did not read AWS's price pages, so the first plan will confirm the monthly cost.

The main alternative is running the app in containers (Amazon ECS on Fargate), which I'd pick instead if the app turns out to need something running all the time. It costs more when idle.

One honest note: booking, intake and reminders are things you can already buy. The part worth building yourself is the part that is your idea: scheduling built for the front desk, booking a whole run of visits, reminders a patient can reply to, and noticing when authorized visits are running out. The team will keep asking whether a piece should be bought instead of built.

This is a starting point. The first plan the team writes confirms or changes it, and nothing is installed today. If you have a preference, say so now.

### Rules I'd write into the team

1. **Use the clinic's words.** It is "physical therapy" or "PT", never "physiotherapy". The first visit is an "evaluation" or "eval". The "plan of care" is the course of visits. A "no-show" is not a "late cancel". (You said this.)
2. **Made-up patients only while building.** Real patient information never appears in tests, experiments, mock-ups, logs or anything typed into an AI tool. (I'm proposing this.)
3. **Patient information only goes into services covered by a signed agreement.** On AWS, that means only services on AWS's HIPAA list, and only after the AWS agreement is accepted. Any other outside service needs its own agreement first. (I'm proposing this.)
4. **Messages to patients say as little as possible.** A text or email carries the clinic's name, the time and a link. Never the reason for the visit, a diagnosis, or billing or insurance details. (I'm proposing this.)
5. **Nobody says "HIPAA compliant" or "HIPAA certified"**, on the website, in the product or in a sales conversation, until the privacy specialist has reviewed the wording and a real lawyer has agreed to it. (I'm proposing this.)

### How you'll work with it

1. **Find out first.** When something is uncertain, the team researches it or runs a small experiment (`/run-experiment`) before anyone plans around a guess.
2. **Plan before building.** `/plan-feature` has the right specialists look at a feature, writes a plan you can read, and waits for your yes.
3. **Build to the plan, then check it.** The engineer builds, the testers and reviewers check, and you get a plain statement of what works and what doesn't.

You make the decisions. The team's job is to bring you a recommendation and the reasons.

### What I'll create

The folder is empty today, so everything is new and nothing existing is touched.

    NEW     TEAM.md                                  ← your guide to the team; start here
    NEW     CLAUDE.md                                ← the working rules Claude reads every session
    NEW     .claude/agents/                          ← 15 briefings, one per team member above
    NEW     .claude/skills/plan-feature/SKILL.md     ← the /plan-feature command
    NEW     .claude/skills/run-experiment/SKILL.md   ← the /run-experiment command
    NEW     requirements/main_prd.md                 ← a first draft of your requirements, from what you told me
    NEW     requirements/plans/README.md
    NEW     experiments/README.md
    NEW     research/README.md
    NEW     research/2026-12-06-domain-brief.md      ← what I found out, with sources

(`.claude` is a hidden folder. If you can't see it in your file browser, ask me to show you what's in it.)

### What I won't do

- Delete, overwrite, move or rename anything that's already here.
- Write any application code, install anything, or touch a cloud account.

**Shall I create these?** Tell me what to change, or say go. You can run `/founding-team:assemble` again later to add to the team.

---

*Priya's reply: "Looks good, go."*

---

## What the founder is told at the end

Done. Here is what now exists in your project folder. It was empty before, so nothing was changed or left untouched.

    TEAM.md                                  ← your guide to the team
    CLAUDE.md                                ← the working rules Claude reads every session
    .claude/
      agents/                                ← 15 briefings, one per team member
        product-manager.md
        physical-therapy-practice-expert.md
        hipaa-compliance-expert.md
        ui-ux-designer.md
        aws-architect.md
        software-engineer.md
        security-engineer.md
        test-engineer.md
        qa-engineer.md
        devops-engineer.md
        business-strategist.md
        sales-advisor.md
        marketing-expert.md
        legal-privacy-advisor.md
        finance-advisor.md
      skills/
        plan-feature/SKILL.md                ← the /plan-feature command
        run-experiment/SKILL.md              ← the /run-experiment command
    requirements/
      main_prd.md                            ← first draft of your requirements
      plans/README.md
    experiments/README.md
    research/
      README.md
      2026-12-06-domain-brief.md             ← what I found out, with sources

No application code was written, nothing was installed, and no AWS account was touched.

**`TEAM.md` is your guide, and it is the one file worth reading now.** It says who is on the team, what to ask each of them, and what you should check for yourself.

The new team members are picked up within a few seconds. If `/plan-feature` or one of the agents is not found, close Claude Code and open it again once.

**What to type next**, in this order:

1. Go through the requirements. The draft has four requirements and twenty-one open questions, which is normal after one conversation.

   `Use the product-manager to go through the draft requirements with me, one section at a time, and ask me what is missing.`

2. Settle the biggest unknown before building anything.

   `We are assuming a small PT clinic will pay a monthly subscription for booking, intake and reminders when the all-in-one tools it could buy (Jane, PtEverywhere, WebPT) already include them. Use /run-experiment to find out cheaply.`

3. Plan the first feature.

   `/plan-feature let a new patient fill in their intake forms on their phone before their evaluation`

Three things to know before you start:

- **I could not open the government's own HIPAA guidance pages today.** The website refused automated access. I read the regulation's text instead, and everything in the files says which of the two it rests on. Reading those pages yourself in a browser, and an hour with a lawyer who works with healthcare software companies, are the first things in the "What to check for yourself" section of `TEAM.md`. Until then, nothing real about a patient goes into the product.
- **Registering to send text messages takes weeks.** When you plan reminders, ask the team to put that at the front.
- **A suggestion for a first research task:** the HIPAA rules are long and the team will go back to them often. Ask for a plain-words digest of the sections that apply to you, saved in the `research` folder, so every specialist reads the same thing. For example: `Use /run-experiment to write a digest of the HIPAA sections that apply to a business associate like us, quoting the text.`

This folder is not under version control (git) yet, so there is nothing to commit. If you set that up later, save these files first.

I'll stop here. Nothing further happens until you type one of the three prompts above.
