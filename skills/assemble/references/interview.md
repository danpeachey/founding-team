# The interview

Six things to learn, and one to listen for. Skip any that the project folder or the founder's opening line already answered, and say
what you took from where ("Your README says this is a Next.js app on Vercel, so I won't ask about the stack").

Use the AskUserQuestion tool for the multiple-choice questions when it is available (it takes up to four
questions per call, each with two to four options, and adds an "Other" box on its own). Ask the open questions
as ordinary chat. If the tool is not available, ask everything in chat, one question at a time.

## 1. What are you building, and what is the goal? (open, in chat)

Ask it in one go:

> In a few sentences: what are you building, who is it for, and what would make you say it worked a year
> from now?

If they answer in one line, ask one follow-up for whichever of the three is missing. Do not run a workshop.
You want:

- **What it is**, in one clause you can reuse ("a booking and intake app for small physiotherapy clinics").
- **Who uses it and who pays**, if those differ.
- **The goal**: a business outcome, not a feature list.
- **The name**, if it has one. If not, use a plain descriptive working name that is obviously provisional
  ("Clinic Booking"), and say that you did. Do not invent a brand name: you cannot check it is free to use,
  and it would be written into every file. Tell them that renaming later is a find-and-replace.

Also listen for, but do not interrogate: whether anything is built yet, whether it uses AI on customers'
content or to make decisions about people, whether it handles money, health, children's or other sensitive
data, whether a mistake in the product could hurt someone (a wrong allergen list, dose or financial
figure), and anything they already know they must comply or integrate with. Each of these changes the team.

**If the founder has worked in the industry themselves, they are your best source on how the work is done.**
Ask them three or four short questions for the industry specialist: how a normal day or job runs from start
to finish, what goes wrong most often, which words outsiders get wrong, and what they dislike about the
tools they use now. Their answers go into the specialist marked "(from the founder)", ahead of anything you
find on the web.

## 2. Which industry? (only if not obvious)

Usually the overview answers it. State your reading and move on: "I'll treat this as healthcare, outpatient
physiotherapy specifically." Ask only when it is unclear or when the product sits across two industries
(a payments tool for dentists is both healthcare and financial services, and both matter).

Be specific. "Healthcare" is too broad to build a specialist from; "outpatient physiotherapy clinics in the
US" is not. Use the name for the field that the customers themselves use in that country, and if it
differs from the founder's word for it, tell them.

## 3. Where are the first customers? (multiple choice)

The answer decides which laws and standards apply, so it shapes the specialists and the legal advisor.

- United States
- United Kingdom
- European Union
- Somewhere else, or several of these (they will say which)

Rules often differ inside a country too (between US states, or the nations of the UK). You need not ask,
but when your research finds such a difference, record "which part first?" as an open question.

## 4. Which cloud? (multiple choice)

Ask which cloud they intend to run on. The team gets an architect who is an expert in that specific cloud,
not a generic one.

- **Google Cloud (GCP)**
- **Amazon Web Services (AWS)**
- **Microsoft Azure**
- **Not sure, recommend one**

"Other" covers everything else (Cloudflare, Vercel with Supabase, DigitalOcean, Fly.io, on-premises). Take
whatever they name seriously; the architect is named for it (see `roster.md`).

If they ask you to recommend, choose on these grounds, in this order, and give the reason in one sentence:

1. **What they already have.** Existing credits, an existing account, or a co-founder or contractor who knows
   one cloud beats every other consideration.
2. **What their customers require.** Some enterprise and public-sector buyers name a cloud. Microsoft-centred
   customers lean Azure.
3. **What the product leans on.** Check current offerings before you say this; do not rely on memory.
4. **If nothing separates them**, recommend the one with the simplest path to a small app that costs nearly
   nothing when idle, and say that all three would work.

Startup credit programmes change; if credits would sway the choice, look up the current terms and say what
you found and when.

## 5. The technology stack (ask now only for a preference; recommend after the research)

If code already exists, the stack is whatever is there. Play it back and ask only whether anything is about to
change.

Otherwise, in the interview ask one thing: "Do you, or anyone helping you, already have a preference for
the technology this is built with? Most people don't, and I'll recommend one when I show you the team." Take
any preference seriously and move on.

**Make the recommendation after the research in step 3, and present it in the proposal.** Research changes
the answer more often than you would expect: a service turns out to be retired, or not permitted for the
kind of data the product holds. Recommending first and correcting later costs the founder's trust.

Recommend one stack, in plain words, with a reason per piece, and one alternative. Do not present a menu. A
less technical founder cannot evaluate a framework comparison, and should not have to.

**How to choose**

- **Boring and well documented.** Choose what has the most documentation and the most people who have
  already hit the problems. This is also what the agents build best.
- **One language across the product** where that is possible.
- **Managed services over anything to operate.** Nobody on this team is on call.
- **Costs close to nothing when idle.** Prefer services that scale to zero until real usage says otherwise.
- **Fit the cloud they chose.** Use that cloud's own managed building blocks for compute, database, sign-in,
  file storage and background work. Look up the current names and status of those services on the vendor's
  own pages before recommending them; services get renamed and retired.
- **Buy before build.** If the product is mostly a shop, a booking page, a newsletter or a community, say
  that an existing product may get them to customers faster than custom code, and let them decide. Recommend
  custom building for the part that is actually their idea.
- **Let the product pull the unusual choices.** A phone-first product needs a mobile approach. A product
  that is mostly data analysis may be better in Python. Heavy AI use needs a model provider, a cost cap and a
  way to evaluate output. Regulated data narrows which services are allowed at all; check that against the
  research in step 3 before you settle.

**How to present it** (in the proposal)

Say what each piece does in plain words first, and put the product name after it in brackets, so the
founder can follow without knowing the names:

> - **The app people see:** a website that works well on a phone (built with …), because …
> - **The part behind it that does the work:** …
> - **Where the data lives:** …
> - **Sign-in:** …
> - **Running it:** … on <cloud>. <Give a rough monthly cost while there are few users only if you read
>   the current price pages; otherwise say the first plan will confirm the cost.>
>
> The main alternative is …, which I'd pick instead if ….
>
> This is a starting point. The first plan the team writes will confirm or change it, and nothing is
> installed today.

Record the result as **provisional**. The generated team treats the stack as decided only once the first
approved plan writes it into `requirements/architecture.md`.

## 6. Build only, or business advice too? (multiple choice)

Every team gets a business strategist, because building decisions are business decisions: who it is for, what
to build first, what to charge, when to say no. Ask whether they want more than that:

- **Build team only** (the strategist is still included)
- **Build team plus business advisors**: sales, marketing, legal and privacy, finance and fundraising
- **Build team plus some of those** (they will say which)

Recommend the legal and privacy advisor whatever they choose here, and say why in one sentence, when any of
these is true: the product holds health, financial or children's data or detailed personal records (a name
and an email for sign-in does not count); it uses AI on customers' own content; or a mistake in the product
could hurt someone or leave the customer liable. It is their call.

If they chose the legal or the finance advisor, ask two quick things those advisors need: where the company
is (or will be) based, and how they expect to charge. If they do not know yet, that is fine; it becomes an
open question, not a guess.

## Listen for: a preference about cost

You do not ask about AI models in the interview; the proposal offers the choice. But if the founder says
anything about keeping costs down, or about wanting the most careful answers, note it and apply it to the
proposal before you show it, so they do not have to say it twice.

## Play it back

Before you research, confirm in five or six lines:

> **Here's what I have:**
> - **Building:** …
> - **For:** …, in …
> - **Goal:** …
> - **Industry:** …
> - **Cloud:** … (and any technology preference)
> - **Team:** build team, plus …
>
> Next I'll spend a few minutes researching how this industry works and which rules and standards apply,
> then show you the team and the technology I'd propose. Nothing gets created until you've seen it and said yes.

Correct anything they correct, then go to the research.
