## Proposed team for PrepLedger

**What I understood:** PrepLedger is a recipe costing and allergen matrix tool for independent restaurants in
the UK. The chef types the recipes in once, supplier prices are updated as invoices come in, and it shows the
GP (gross profit) on every dish, flags when a price rise has wrecked one, and keeps the allergen matrix up to
date and printable. The chef uses it, usually on a tablet in the kitchen; the owner pays. The goal is 200
restaurants paying about £30 a month within a year, with running costs kept low because you are paying for
this yourself. Nothing is built yet. It will run on Google Cloud, and you have no technology preference.

**What I found out** (2026-12-06):

- **The allergen rules are real law, and the matrix is the risky part of the product.** Food businesses must
  tell customers about 14 named allergens. For restaurant food the law (the Food Information Regulations 2014
  and the retained EU food information rules) still lets a restaurant give this "by any means", including by
  word of mouth with a sign. The Food Standards Agency's best-practice guidance says it should be in writing,
  backed by a conversation, and kept accurate when ingredients or suppliers change. I read these on the
  official pages today. Local councils enforce them.
- **Those rules are about to move.** The Food Standards Agency's allergen guidance now carries a notice,
  dated 23 November 2026, that it "will change" because the UK and the EU signed a food-standards agreement
  on 20 November 2026 (the SPS agreement, due to apply from 1 March 2028). I could not confirm today what
  changes for allergen information. Separately, a campaign to make written allergen information compulsory
  ("Owen's Law") has the regulator's backing, and I found no sign that it has become law; that part is from
  search results only.
- **The rules differ a little by nation.** England, Wales and Northern Ireland follow the Food Standards
  Agency; Scotland has its own regulator, Food Standards Scotland, which also gives restaurants a free
  allergen and calorie tool called MenuCal. "Which part of the UK first?" is an open question for you.
- **How the work is done matches what you told me**, and the official guidance names your nightmare
  directly: it tells restaurants to check "whether ingredients in products have changed" and to update
  allergen information after any last-minute substitution. Your own account is the main source here.
- **Others are in this market, mostly above or beside your price.** FoodCore (UK) charges £25, £40 or £65 a
  month and puts the allergen matrix on its top plan or as an £8 add-on; MarketMan starts at $249 a month;
  Access Procure Wizard is built for groups and does not publish a price (all three read on the vendors' own
  pages today). Other prices I saw came from listing sites and are not confirmed. Erudus is the UK food
  industry's shared database of product allergen data, filled in by manufacturers; it may matter a great
  deal to you, and I have not checked what access costs.

**One thing to take seriously before launch:** if PrepLedger prints an allergen matrix that is wrong and a
customer is hurt, the restaurant is legally responsible for the information, and you would want to know
where you stand too. Nobody on a build team can answer that. It needs a solicitor before the first paying
restaurant, and I have written it into the list of things to check.

### The team

| Agent | What they do for you | Why on this project | Model |
| :--- | :--- | :--- | :--- |
| `product-manager` | Turns your ideas into a clear, written list of what to build, with a test for each item | Nothing is built, so the written requirements are the only thing the team can plan against | faster |
| `restaurant-kitchen-expert` | Keeps the product true to how an independent kitchen really runs | Holds what you told me (orders the night before, delivery notes, invoices later, GP not "margin", yield, covers) so every screen is checked against a real kitchen | faster |
| `allergen-information-expert` | Knows the UK allergen information rules in depth and checks work against them | The allergen matrix is the feature where a mistake can hurt someone; this one reads the regulator's pages every time instead of trusting memory | faster |
| `ui-ux-designer` | Designs the screens and how people move through them, and makes mock-ups you can click | A chef on a tablet in a working kitchen, with wet hands and no time, is a hard person to design for | faster |
| `gcp-architect` | Decides which Google Cloud services to build on, and what they will cost | You are paying the bill yourself; every design comes with a monthly cost in plain money | faster |
| `software-engineer` | Writes the code, to an approved plan | Nothing gets built without one | faster |
| `security-engineer` | Looks at every plan and sensitive change the way an attacker would | Each restaurant's supplier prices, recipes and GP are commercially sensitive, and one restaurant must never see another's | faster |
| `test-engineer` | Writes automated checks that run on every change, so things that worked keep working | A costing sum or an allergen that silently goes wrong after a later change is the worst kind of bug here | faster |
| `qa-engineer` | Uses each finished feature the way a real chef or owner would and tells you plainly if it is ready | "The tests pass" does not tell you a chef can update a price from an invoice mid-service | faster |
| `devops-engineer` | Gets the product from a laptop to running on the internet, safely, with cost alerts | Sets the spending alerts on Google Cloud before anything is switched on | faster |
| `business-strategist` | Weighs in on judgement calls: who it is for, what to build first, pricing, what to say no to | 200 restaurants at £30 is a pricing and reach question as much as a building one. With no sales, marketing or finance advisor, this one covers the basics of each | faster |

- `restaurant-kitchen-expert` knows what a general engineer would not: that a kilo of whole fish is not a kilo
  of fillet, that the invoice arrives days after the delivery, that costing only happens when the menu
  changes, and that a supplier swapping one brand of mayonnaise for another is an allergen event.
- `allergen-information-expert` knows the 14 allergens exactly as the law lists them (including the
  exceptions), the difference between food served on a plate and food packed on site before sale (which
  needs a full ingredients label), what the regulator says "accurate" means, and that a "free from" claim is
  a guarantee.
- Rules that did not get their own specialist: the calorie labelling rules (England, businesses with 250 or
  more employees, so not your customers today) and the watch on the coming rule changes go to
  `allergen-information-expert`. How supplier invoices arrive, including the move to compulsory electronic
  invoices from 2029, goes to `restaurant-kitchen-expert`. For UK data protection law, `security-engineer`
  covers the technical safeguards, but **nobody on this team covers what the law itself requires, your
  contract terms with restaurants, or your liability if an allergen matrix is wrong. Those go to a
  solicitor.**
- Considered and left out: a legal and privacy advisor (I recommended one because a mistake in this product
  could hurt someone; you said not for now, and it can be added later); sales, marketing and finance
  advisors (you asked for the build team only); a separate data-quality specialist (the kitchen expert and
  the test engineer cover the sums between them); a technical writer (no help pages yet).

**About the "Model" column.** Claude comes in a stronger, slower, more expensive version and a faster,
cheaper one. I would normally put the roles where a wrong call is costly (the architect, security, the
allergen specialist and the strategist) on the stronger one. You said you need to keep running costs down, so
I have put everyone on the faster one. One caution: the allergen specialist is a role whose wrong answer
could hurt a person. On anything that matters there (what goes on a printed matrix, what the product claims),
ask for its answer to be double-checked, and say "put the allergen specialist on the stronger model" if you
ever want to change this.

### The technology (provisional)

- **The app people see:** a website that works well on a kitchen tablet and can be added to its home screen
  like an app (built with Next.js and React, in the TypeScript language), because it is the most widely
  documented way to build this, and one language is used across the whole product.
- **The part behind it that does the work:** the same app's server side, running in a service that switches
  itself off when nobody is using it and costs nothing while it is off (Cloud Run).
- **Where the data lives:** a managed database with nothing to look after and a free daily allowance, held in
  Google's London data centre (Firestore). Invoice PDFs and photos go in file storage in the same place
  (Cloud Storage).
- **Sign-in:** Google's managed sign-in service, with email or a Google account (Firebase Authentication,
  which runs on Identity Platform), free up to 50,000 active users a month on the price page I read today.
- **Running it:** all on Google Cloud. I read Google's price pages today: the app server, the database and
  sign-in each have a free monthly allowance that a handful of restaurants should fit inside, so my estimate
  is a few pounds a month or less at the start. That is an estimate, not a quote; the first plan will work
  it out properly.
- **Taking payment:** use an existing subscription payment service, not something built. I have not
  researched which; the first plan that touches payment will.

The main alternative is a traditional database (Cloud SQL for PostgreSQL), which I'd pick instead if the
first plan finds that costing sums across recipes, sub-recipes and price history are awkward in Firestore.
It is charged for every second it is running, whether or not anyone is using it, so it adds a fixed monthly
cost.

Whether supplier prices are typed in from the invoice or read from it automatically is not decided. Google
has a service that reads invoices (Document AI's Invoice Parser); it is a paid service whose price I did
not read today, and I have not tested it on a UK supplier invoice. That is a good first experiment.

This is a starting point. The first plan the team writes will confirm or change it, and nothing is
installed today. If you have a preference, say so now.

### Rules I'd write into the team

1. Keep the running cost down: every plan says what it adds to the monthly bill, and nothing that costs
   money is switched on without your yes. (You said this.)
2. Use the kitchen's words on every screen: GP and GP percent, never "margin"; yield; covers. (You said
   this.)
3. Show something useful from whatever has been entered so far. The product never demands that everything
   is entered perfectly before it shows a costing, and it is built for one independent site, not a chain
   with a head office. (You said this, about the tools you have tried.)
4. The one exception to rule 3 is allergens: a matrix is never shown or printed as complete while any
   ingredient in it has allergens that are unknown or unconfirmed. It says which dishes are unconfirmed.
   (I'm proposing this.)
5. PrepLedger never says a dish is "free from" an allergen, and never says a restaurant is "compliant". It
   shows what is in the dish according to what the restaurant entered. (I'm proposing this.)
6. Real restaurants' recipes, supplier prices and invoices never appear in tests, experiments or examples.
   Made-up data only. (I'm proposing this.)

### How you'll work with it

1. **Find out first.** When something is uncertain, the team researches it or runs a small experiment
   (`/run-experiment`) before anyone plans around a guess.
2. **Plan before building.** `/plan-feature` has the right specialists look at a feature, writes a plan you
   can read, and waits for your yes.
3. **Build to the plan, then check it.** The engineer builds, the testers and reviewers check, and you get a
   plain statement of what works and what doesn't.

You make the decisions. The team's job is to bring you a recommendation and the reasons.

### What I'll create

    NEW     TEAM.md                                  ← your guide to the team; start here
    NEW     CLAUDE.md                                ← the working rules Claude reads every session
    NEW     .claude/agents/                          ← 11 briefings, one per team member above
    NEW     .claude/skills/plan-feature/SKILL.md     ← the /plan-feature command
    NEW     .claude/skills/run-experiment/SKILL.md   ← the /run-experiment command
    NEW     requirements/main_prd.md                 ← a first draft of your requirements, from what you told me
    NEW     requirements/plans/README.md
    NEW     experiments/README.md
    NEW     research/README.md
    NEW     research/2026-12-06-domain-brief.md      ← what I found out, with sources

Nothing exists in this folder yet, so there is nothing to leave alone.

(`.claude` is a hidden folder. If you can't see it in your file browser, ask me to show you what's in it.)

### What I won't do

- Delete, overwrite, move or rename anything that's already here.
- Write any application code, install anything, or touch a cloud account.

**Shall I create these?** Tell me what to change, or say go. You can run `/founding-team:assemble` again
later to add to the team.

---

## The founder asked a question

**Tom:** "Do I really need a separate test engineer and QA engineer? What's the difference?"

**Reply:**

They do different jobs and catch different things.

- The **test engineer** writes automated checks: small programs that run every time anything changes, for
  as long as the product exists. For PrepLedger that means things like "butter goes up 20%, so every dish
  with butter in it shows the new cost" and "swap the mayonnaise for one with mustard in it, so mustard
  appears on every dish that uses it". Without them, a feature that worked in March breaks quietly in June
  when something nearby is changed, and nobody notices.
- The **QA engineer** (QA is quality assurance: checking the finished thing) picks up each finished feature
  and uses it by hand, the way a chef on a tablet would. It catches what automated checks cannot: the
  button that is too small for wet fingers, the screen that makes no sense halfway through service, the
  printed matrix that runs off the page. Without it you get "the tests pass" and a feature a real person
  cannot use.

Neither costs you anything until it is used, and both run on the faster model. I'd keep both. It is your
team, though: if you would rather drop one, say which and I'll take it out.

Shall I create the files as listed, or would you like to change anything?

**Tom:** "OK, makes sense. Go."

*(Treated as approval of the proposal as last shown: the eleven agents and the files marked NEW.)*

---

## What the founder is told at the end

Done. Here is what now exists in your project folder. Nothing was there before, so nothing was left
untouched or changed.

    TEAM.md                          ← your guide to the team
    CLAUDE.md                        ← the working rules Claude reads every session
    .claude/
      agents/                        ← 11 briefings: product-manager, restaurant-kitchen-expert,
                                        allergen-information-expert, ui-ux-designer, gcp-architect,
                                        software-engineer, security-engineer, test-engineer, qa-engineer,
                                        devops-engineer, business-strategist
      skills/plan-feature/SKILL.md   ← the /plan-feature command
      skills/run-experiment/SKILL.md ← the /run-experiment command
    requirements/
      main_prd.md                    ← first draft of your requirements
      plans/README.md
    experiments/README.md
    research/
      README.md
      2026-12-06-domain-brief.md     ← what I found out, with sources

No code was written, nothing was installed, and no Google Cloud account was touched.

**`TEAM.md` is your guide, and it is the one file worth reading now.** It says who is on the team, what to
ask each of them, and what you should check for yourself. The first item on that list is to see a solicitor
before the first paying restaurant.

The new team members are picked up within a few seconds. If `/plan-feature` or one of the agents is not
found, close Claude Code and open it again once.

**What to type next**, in this order:

1. Go through the requirements. The draft has more questions in it than answers, and you are the one who
   can answer most of them:

   `Use the product-manager to go through the draft requirements with me, one section at a time, and ask me what is missing.`

2. Settle the biggest unknown before anything is built:

   `We are assuming a chef will keep getting supplier prices off invoices and into PrepLedger every week, when the invoice turns up days after the delivery as a PDF or a bit of paper. If that's wrong, the GP figures go stale and it's the old spreadsheet again. Use /run-experiment to find out cheaply.`

3. Plan the first feature:

   `/plan-feature a chef enters one recipe with its ingredients and sees what the dish costs and its GP, even when some prices are missing`

One suggestion for early on: the allergen specialist's most detailed source, the Food Standards Agency's
technical guidance, is long, and I only read its front page today. A good first piece of research is a
short digest of the parts that matter to PrepLedger, saved in `research/`. You could ask for it with:
`Use /run-experiment to write a digest of the FSA allergen technical guidance for PrepLedger.`

This folder is not under version control (git, the usual way of keeping a history of a project's files), so
there is nothing to commit. If you would like the team's files saved that way, ask and I will explain what
it involves.

I'll stop here. Nothing more happens until you type one of the prompts above.
