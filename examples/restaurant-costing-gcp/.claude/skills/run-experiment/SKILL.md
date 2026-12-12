---
name: run-experiment
description: Answer an open question for PrepLedger with research or a small, disposable experiment before anyone plans or builds around a guess. Load this when a decision rests on something nobody has checked - whether a service, library or approach does what is needed, how a rule or standard applies, whether users can follow a design, whether customers want something - or when plan-feature finds an unknown. Produces a short written record with the question, the evidence and a decision.
---

# Find out before you build

Most expensive mistakes on a project start as a guess that nobody wrote down. This skill turns a guess
into a question, answers it as cheaply as possible, and records the answer where the team will find it.

## When to use this

Whenever a decision depends on something not yet known. For example, on this project:

- Can an invoice-reading service (such as Google's Document AI Invoice Parser) pull the product, pack size
  and price off a UK foodservice supplier's invoice accurately enough to be worth what it costs (its price
  was not read at set-up), or is typing the lines in quicker and safer?
- When a supplier substitutes a product, what do the delivery note and the invoice actually show, and can
  the new product's allergens be found anywhere other than the label on the tub?
- Will owners of independent restaurants pay about £30 a month for this, when one UK competitor charges
  £25 to £65 and Scotland's food regulator gives away an allergen tool?

The requirements list the riskiest assumptions in section 9, cheapest first. Start there.

Experiments do not need an approved plan. They need a question.

## Step 1: Write the question before anything else

One question per experiment. Write down:

- **The question**, in one sentence that could be answered.
- **The decision it feeds.** What will we do differently depending on the answer? If nothing would change,
  do not run it.
- **The rule, decided now:** what result means "yes" and what means "no". Deciding this before you look
  stops you from talking yourself into the answer you wanted.
- **The time limit.** Most experiments here should take an hour to a day. If it is going to take longer,
  the question is too big; split it.

Check `experiments/` and `research/` first. If the question has been answered, use the answer, or say what
has changed that makes it worth asking again.

## Step 2: Pick the cheapest method that would settle it

In rising order of cost:

1. **Desk research.** Read the documentation, the regulator's page, the price page, the competitor's
   product. Use primary sources and note the date. This settles more than people expect.
2. **Ask a specialist agent** a specific question. On how a kitchen works, ask Tom as well: they have done
   the job for fifteen years.
3. **A mock-up.** A clickable design under `design/` answers "can a chef follow this on a tablet?" without
   any working code.
4. **A spike.** The smallest piece of real code that answers the question, run locally against stand-ins.
5. **A test with real people**: a conversation with a chef or an owner, a page describing something not
   built yet, a manual version of the service for a handful of restaurants. Tom runs these; you prepare
   them and help read the results.

Say which you chose and why it is enough.

## Step 3: Run it

- **Experiment code is disposable.** It lives in `experiments/<name>/`, it can be rough, and it never
  moves into `code/`. What graduates is the finding; the real implementation is written fresh from
  a plan.
- **Hard limits:** no real customers' data, no production systems, nothing that costs money, and no
  message to a real person, unless Tom has said yes to that specific thing. A real restaurant's recipes,
  supplier prices or invoices never go into an experiment or into this repository: make up invoices and
  menus that look like the real thing (agreed at set-up, 2026-12-06). If only a real invoice will answer
  the question, it stays on Tom's own device and Tom reports what happened. Nothing produced by an
  experiment (a matrix, a label, a costing) is ever given to a restaurant to use with customers. No secrets
  in the write-up or in any saved output.
- A paid service, including a free trial that needs a card or a charge for reading invoices,
  counts as "costs money". Say what it will cost and get Tom's yes first.
- Record commands and their output as you go, not from memory afterwards.
- Bring in the specialist who would know what a good result looks like.
- Stop at the time limit. "We could not find out in a day" is a result; write it up and decide what next.

## Step 4: Write it up

**Research** goes in `research/<YYYY-MM-DD>-<topic>.md`. **An experiment** gets a folder,
`experiments/<kebab-name>/`, with a `README.md`. Both use the same headings:

```markdown
# <the question, as the title>

**Date:** … **Status:** Running / Done **Feeds:** <the decision, requirement ID or plan it informs>

## In plain words
Three or four lines for Tom: what we wanted to know, what we found, what we recommend.

## Question
The question, the decision it feeds, and the rule that was set before running.

## What was tried
What was done, in enough detail that someone could repeat it. For research: what was read, with links and
the date read.

## What was found
The evidence: output, measurements, quotes, screenshots. Then what it means. Keep what was observed
separate from what you conclude. Say what was not tested.

## Decision
The answer to the question under the rule, and the recommendation. If the result was unclear, say so.

## What it changes
The requirement, plan or architecture decision this affects, and any follow-up question it raised.
```

For research, label each fact the way `research/README.md` says: *read* on the primary source, *excerpt*
from a search result or a summary, or *general knowledge*.

A result that says "no" or "this does not work" is as valuable as a "yes". Write it up the same way; it is
what stops the team from trying the same thing again in three months.

## Step 5: Feed it forward

- Add a row to the index table in `experiments/README.md` or `research/README.md`.
- Update whatever the finding changes: have `product-manager` close or reword the open question in
  `requirements/main_prd.md`, add the experiment to the `Evidence:` line of the plan it supports, or record
  the decision in `requirements/architecture.md`.
- If the finding raised a question only a licensed professional can answer (a lawyer, an accountant, an
  auditor), write the question down in the write-up, worded so it could be sent as it is.
- Tell Tom the answer in plain words, and what you recommend doing next.
