# Choosing the team

## Research before you propose

The specialists are only as good as what you find out here. Aim for answers to four questions, about the
specific industry and country from the interview.

1. **How is the work really done?** The roles involved, the order things happen in, the documents and
   handoffs, the vocabulary practitioners use and what each term means precisely, and what they complain
   about in the tools they use today.
2. **What governs it?** Laws and regulators, industry standards and certifications, data and interchange
   formats, and the specifications the product must read, write or conform to. For each: the name, who
   publishes it, the current version, whether it is mandatory or expected, and what it means for a product
   like this one.
3. **Who decides to buy, and what do they check first?** The buyer, the budget, the procurement or security
   hoops, and the trust signals this market looks for.
4. **What already exists?** The handful of products a customer would compare this one to, how they charge,
   and the obvious gap.

**How to run it**

- Keep it small: a handful of searches, then read the best few sources properly. If you use research
  subagents, run at most three at a time and give each a search cap. Web search is a shared, limited resource.
  The vendor-documentation checks the architect and DevOps templates ask for (current service names, the
  budgeting feature) are on top of this; budget a few page reads for them.
- Prefer primary sources: the regulator, the standards body, the specification itself, the vendor's own
  pricing page. Trade press and practitioner forums are good for question 1.
- **Question 1 is the one the web answers worst and the founder often answers best.** If they have worked
  in the field, what they told you in the interview is the primary source for it.
- For every fact you intend to put into an agent, keep the source, the date, and **how you know it**, using
  three plain labels: *read* (you read it on the primary source), *excerpt* (a search result or a summary
  of the page, not the page itself), or *general knowledge* (not checked). Be honest about which is which;
  a page fetched through a summarising tool is an excerpt. To read a page for real, fetch its text yourself
  (for example with `curl` to a temporary folder outside the project) and find the passage in it. Do this
  for the few facts the team will lean on hardest: what a rule requires, a price, a limit, a date. The
  rest can stay labelled as excerpts.
- If the founder named something they must comply or integrate with, start there.
- Stop when you can name the specialists and say what each would know. This is a brief, not a report.

If you find that the product as described may not be lawful, or needs a licence the founder did not mention,
say so in the proposal. Do not bury it in an agent.

## The roster

### Core team (always)

| Agent | Template | Default model | What they do, in plain words | Without them |
| :--- | :--- | :--- | :--- | :--- |
| `product-manager` | `agents/product-manager.md` | sonnet | Turns your ideas into a clear written list of what to build, with a test for each item | Features get built from a vague sentence and come out wrong |
| `ui-ux-designer` | `agents/ui-ux-designer.md` | sonnet | Designs the screens and how people move through them, and makes mock-ups you can click | You see the design for the first time after it is built |
| `software-engineer` | `agents/software-engineer.md` | sonnet | Writes the code, to an approved plan | Nothing gets built |
| the cloud architect (named below) | `agents/platform-architect.md` | opus | Decides which services of your cloud to build on, and what they will cost | An over-built or wrongly built foundation that is expensive to change |
| `security-engineer` | `agents/security-engineer.md` | opus | Looks at every plan and sensitive change the way an attacker would | A leak or break-in you find out about from a customer |
| `test-engineer` | `agents/test-engineer.md` | sonnet | Writes automated checks that run on every change, so things that worked keep working | Old features break silently when new ones are added |
| `qa-engineer` | `agents/qa-engineer.md` | sonnet | Uses each finished feature the way a real customer would and tells you plainly if it is ready | "The tests pass" but a real person cannot get the job done |
| `devops-engineer` | `agents/devops-engineer.md` | sonnet | Gets the product from a laptop to running on the internet, safely, with cost alerts | Fragile launches, no way to roll back, surprise bills |
| `business-strategist` | `agents/business-strategist.md` | opus | Weighs in on judgement calls: who it is for, what to build first, pricing, what to say no to | Good engineering spent on the wrong thing |
| at least one industry specialist (below) | `agents/industry-expert.md` | sonnet | Keeps the product true to how the work is really done in your field | Generic software that people in the trade do not recognise |
| a standards specialist, if research finds one (below) | `agents/standards-expert.md` | opus | Knows one set of rules or one specification in depth and checks work against it | A failed audit, a lost deal or a rebuild |

Use the last two columns when you write the proposal and when the founder asks why a role is there. The
test engineer and the QA engineer are the pair founders most often ask about: one writes automated checks
that keep running forever, the other tries the finished feature by hand as a customer. They catch different
things.

If the product has no screens at all (an API, a data pipeline, a command-line tool), keep `ui-ux-designer`
but write it for the experience the product does have: the developer's first ten minutes, error messages,
documentation and naming.

### The cloud architect is named for the cloud

Never generate a generic "cloud architect". Name the file and the agent for the platform the founder chose,
and write it as an expert in that platform.

| Founder chose | Agent name |
| :--- | :--- |
| Google Cloud | `gcp-architect` |
| AWS | `aws-architect` |
| Azure | `azure-architect` |
| Something else | `<platform>-architect`, for example `cloudflare-architect`, `supabase-architect` |

If the product runs on two platforms that each matter (say, a front end on one host and data on another),
one architect covers both and is named for the platform that holds the data and accounts for most of the
bill. Wherever a template says `{{CLOUD}}`, write both ("Vercel and Supabase") and reword any sentence that
assumes a single platform.

### Industry and standards specialists (from your research)

This is where the team stops being generic. Choose from three kinds.

**The practitioner (always one).** A veteran of the industry who keeps the product honest about how the work
is really done. Template: `agents/industry-expert.md`. Name it for the field, specifically:
`physiotherapy-practice-expert`, `restaurant-operations-expert`, `freight-forwarding-expert`. Not
`industry-expert`, and not `healthcare-expert` when the product is for one corner of healthcare. Use the
word for the field that the customers use in their country.

**The standards specialist (zero to two).** One per governing standard, regulation or specification that is
deep enough that getting it wrong means a rebuild, a failed audit or a lost deal. Template:
`agents/standards-expert.md`, which has two variants:

- a **specification** the product must conform to or interoperate with (a data format, a protocol, an
  industry schema): `fhir-interoperability-expert`, `open-banking-api-expert`;
- a **regulatory or certification regime**: `hipaa-compliance-expert`, `pci-dss-expert`,
  `food-labelling-compliance-expert`.

Add one only when your research found something real. Many products have a practitioner and no standards
specialist, and that is a fine answer. Do not invent a regime to fill the slot.

A regime does not have to be about data. Food labelling, building codes, financial conduct and safety
rules all fit the regulatory variant; adapt its wording to the kind of rule it is.

**Every rule or standard your research found must have a named owner on the team**, even when it does not
get its own specialist. A second regime usually goes to `legal-privacy-advisor` if the team has one, with a line in that agent
saying so. Without one, a rule about how the trade works (how invoices are issued, what a licence
requires day to day) can go to the practitioner, and a small rule next door to a specialist's regime can
go to that specialist. A law nobody on the team is equipped to read (data protection, contracts,
liability) goes to nobody: say so in the proposal, in the rules file and in `TEAM.md` as something to
take to a professional, and make sure no agent's description claims it.

**The counterview (optional, rare).** When the whole product bets on one standard or one approach and a
wrong reading would be expensive, propose a second specialist whose job is to argue from the wider field:
what the alternatives are, how comparable efforts fared, what customers will resist. Use the "counterview"
variant in `agents/standards-expert.md`. The two are consulted in parallel with the same question, and the
plan records both positions and the call that was made. Propose this only when you can say in one sentence
what the bet is.

**Other specialists you may propose when the product calls for one**, each built from
`agents/standards-expert.md` or `agents/industry-expert.md`, whichever is closer:

- an **AI governance reviewer** (`ai-governance-reviewer`), when AI output is central to the product or is
  used to make or inform decisions about people: what is recorded about how each output was made, consent,
  labelling, human review. When AI is a small or later part of the product, give this ground to the
  security engineer and the legal advisor instead;
- a **data quality expert** (`data-quality-expert`), when the product's whole value is its numbers being
  right and the practitioner and test engineer between them would not cover it;
- an **accessibility expert** (`accessibility-expert`), when the buyers are public sector or education and
  accessibility is a procurement gate.

### Business advisors

`business-strategist` is always on the team. Add the others according to the founder's answer:

| Agent | Template | Default model | Add when |
| :--- | :--- | :--- | :--- |
| `sales-advisor` | `agents/sales-advisor.md` | sonnet | founder asked for sales |
| `marketing-expert` | `agents/marketing-expert.md` | sonnet | founder asked for marketing |
| `legal-privacy-advisor` | `agents/legal-privacy-advisor.md` | opus | founder asked for legal; **recommend it anyway** when the product handles health, financial or children's data or detailed personal records, uses AI on customers' content, or could hurt someone or leave the customer liable if it is wrong (the same test as in `interview.md`) |
| `finance-advisor` | `agents/finance-advisor.md` | sonnet | founder asked for finance or fundraising |

### Optional

| Agent | Template | Default model | Propose when |
| :--- | :--- | :--- | :--- |
| `technical-writer` | `agents/technical-writer.md` | sonnet | the product has an API, developer users, or help pages customers will rely on |

## Rules for the roster as a whole

- **Every agent earns its place.** For each one you must be able to tell the founder, in a sentence, what
  would go wrong on this project without it. If you cannot, leave it out.
- **No two agents answer the same question**, except a deliberate counterview pair. Each agent's description
  says what it is for and what it is *not* for, naming the agent to use instead. Work out those borders here,
  before writing any agent, by listing the likely overlaps (architect and devops, architect and security,
  security and legal, product manager and strategist, practitioner and standards specialist, test and QA,
  strategist and sales) and deciding who owns what.
- **Ten to sixteen agents.** Fewer than ten means a required role is missing. The core team with one
  practitioner and all four business advisors is already fourteen, which leaves room for two more. Past
  sixteen the founder cannot hold the team in their head. When you are over, cut in this order and give the
  ground to a named agent each time: `technical-writer` first, then the AI governance reviewer, then a
  second standards specialist.
- **Names are lower-case kebab-case**, the file name equals the `name:` in the file, and every name ends in
  one of `-engineer`, `-architect`, `-expert`, `-manager`, `-designer`, `-strategist`, `-advisor`, `-writer`
  or `-reviewer` (the check script uses those endings to find agent names).
- **If an agent already exists in the project, the founder's file wins.** That covers the same name and
  also an agent doing the same job under another name (an existing `engineer` or `dev` is their software
  engineer). Leave it, build the rest of the team around it, and refer to it by its existing name.

## Models

The defaults above put the roles where a wrong call is expensive (architecture, security, standards, legal,
strategy) on `opus`, and the roles that mostly produce and check work on `sonnet`. The proposal explains
this in plain words (see `proposal.md`) and offers two alternatives:

- **Lower cost**: every agent on `sonnet`.
- **Follow my session**: every agent on `inherit`, so the team uses whichever model the founder is running.

Whatever the founder chooses overrides the `model:` line in every template. If they choose lower cost and
the team includes a specialist whose wrong answer could hurt a person or fail an audit, say so in one
sentence in the proposal, in `TEAM.md`, in the rules file's team table and in that specialist's own file,
and suggest they ask for that specialist's answer to be double-checked on anything that matters.

Use only the aliases `sonnet`, `opus`, `haiku` and `inherit` in generated files, never a dated model ID, so
the team does not go stale when models change.
