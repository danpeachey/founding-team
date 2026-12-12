# Is this the product Tom means, and could a first customer find their way through it?

**Date:** 2026-12-12 **Status:** Done **Feeds:** what goes in `requirements/roadmap.md` and in what order; requirements RCP-01, COST-01, COST-02, COST-03, ALG-01, ALG-02; open questions Q1, Q3, Q4, Q5, Q8, Q14, Q18, Q19, Q20 in `requirements/main_prd.md`.

## In plain words

We wanted to know whether a clickable picture of PrepLedger (a "mock board": pages that open in a browser,
with made-up data and nothing working behind them) is the product Tom means. It is: Tom clicked through
all four journeys and said "Yes, this is the product I mean", with the supplier-swap journey as the heart
of it. He corrected three things about how the morning really goes and reported two display faults on the
allergen matrix; all were changed in one round. What it does not tell us is whether a chef who has never
seen it can find their way through, so we recommend Tom shows it to one or two other chefs before the
swap journey is built. The fixes to the matrix display have not been seen in a browser by the team.

## Question

**The question:** is this the product Tom means, and could a first customer (a chef in an independent
restaurant in England, on a tablet, in a hurry) find their way through it?

**The decision it feeds:** what goes in the roadmap, and in what order. A journey Tom recognises goes in
as drawn. A journey he corrects is changed before it is planned. A journey he does not recognise is dropped
or rethought before any plan is written for it.

**The rule, set on 2026-12-12 before anything was designed:**

- **"Yes, this is it"**: Tom clicks through journeys 1, 2 and 4 on his own, says what should come next
  without being prompted, and asks for nothing more than wording changes.
- **"Not yet"**: Tom stops at a screen unsure what it wants from him, or says "that's not how it works"
  about the main step of a journey. Either is recorded as a finding, with the screen and his words.
- Up to two rounds of changes are made in answer to what he says. After that, further changes are recorded
  here as decisions for the roadmap.

**What this experiment cannot answer:** whether a chef who is not Tom can find their way through. Tom has
done the job for fifteen years and knows what the product is meant to do; a chef seeing it cold does not.
That needs at least one other chef clicking through the board on a tablet (a test with real people, which
Tom runs). It is carried to the roadmap's "Still to find out" list.

**The time limit:** one working session to build and review; Tom's review when he is ready.

**The method, and why it is enough:** a mock-up (method 3 in the `run-experiment` skill). It costs nothing
to run, uses no real data, and a wrong screen is cheaper to find here than after it is built.

## What was tried

**The four journeys**, agreed with Tom on 2026-12-12 ("Yes, those four are right"):

1. A chef starts from nothing and costs their first dish in one sitting. One ingredient has no price; it is
   named as missing and nothing is blocked. Includes what the chef sees the next day after stopping halfway.
2. Someone signing in a delivery marks "different brand today". Every dish using that product shows as
   unconfirmed until the chef checks the label and confirms; then the matrix updates. Includes the bad
   case: the person at the door taps through without marking anything.
3. A chef types in the prices from an invoice and butter has gone up. Dishes turn amber or red against
   their target GP, with what changed. Includes a typed price that looks wrong (£0.60 where £6.00 is
   normal), queried before it changes any dish. Shown as a "this week" page the chef uses and the owner can
   open on a phone.
4. The chef prints the allergen matrix and front of house uses the paper. Nuts and cereals are named,
   unconfirmed dishes are listed as such, nothing is called complete, the printout is dated.

**What Tom has said that the board is built on** (2026-12-12):

- GP is "per portion on the selling price with VAT taken off".
- "Wrecked means it drops below the target for that dish; 70% as the default is fine, but I'd want an
  amber warning within 3 points of the target too." Confirmed: "amber up to 3 points above target, red
  below it."
- "England first."
- "The owner would open a 'this week' page on a phone."

**What on the board is the team's guess, not Tom's word** (each is marked as a guess on the board):
the whole of "mark it at the door, confirm from the label" (Q8 is not decided); the wording of the question
at the back door; how a part-worked GP is labelled; yield entered as a percentage; sub-recipes; the date,
time and restaurant name on the printout; the "ask our staff" line; the column names on the matrix;
"photograph the invoice" shown as a later option; everything about first-time set-up.

**What was built** (2026-12-12, by `ui-ux-designer`): a mock board of 25 static pages and one stylesheet at
[`design/product-vision/index.html`](../../design/product-vision/index.html). Open it by double-clicking
the file. Journey 1 has 7 pages, journey 2 has 7, journey 3 has 5, journey 4 has 4 (two on screen, two
print views), plus the tour page and a list of all eight dishes. Every page carries a mock-up banner; the
print views carry "MOCK-UP: not for use with customers". Everything on it is invented: the restaurant
(Tidewell Kitchen), the people, the suppliers (Westmoor Foodservice, Penmoor Fish, Greenway Veg), the
mayonnaise brands, the dishes and the prices. Only the hake dish shows its recipe; the other seven dishes
are shown as results.

**How it was checked before Tom saw it** (the designer does not sign off its own work):

- `restaurant-kitchen-expert` read every page for whether this is how a kitchen works and speaks.
- `allergen-information-expert` read every page that mentions allergens, then re-read the changed pages
  after the fixes and returned "no must-fix findings".
- `product-manager` checked the journeys against the requirements, followed every link and re-did the sums.
- The coordinating session worked the dishes' figures by hand before the build and checked the figures,
  links and wording on the pages afterwards.
- **Not done:** nobody has seen the pages in a browser or in print preview. The reviewers read the page
  source. The A4 print views may run onto a second page. Contrast and keyboard order were designed for but
  not measured.

## What was found

### What the specialists flagged, and what was done (before Tom's review)

Fixed before Tom saw the board:

- **Allergens (4 must-fix, all fixed and re-checked).** (1) The sheet printed after the label was entered
  said "Every ingredient in these dishes has allergens entered", in the same box style as the warning: a
  "complete" claim in all but name. Removed from the paper; on screen it is now a plain staff note ending
  "PrepLedger has not been told of any change since … It only knows what it is told." (2) "Last confirmed
  by Dani Okafor" on a customer sheet read as one person signing off the whole matrix. Now "Most recent
  label entered: …". (3) The board contradicted itself on which product feeds a dish after a swap. One rule
  is now stated, as a guess: while the old tub may still be in use, a dish shows the allergens of both
  products. (4) The label-entry page started with allergens already ticked and could be confirmed without
  looking. It now starts blank, hides the old product's allergens until after entry, keeps the button off
  until something is chosen, and offers "The label lists none of the 14" and "No label to hand: leave
  unconfirmed" as explicit answers.
- **Kitchen (3 must-fix, all fixed).** (1) Journey 1 showed six prices appearing from nowhere on day one,
  which hid the real work of a first sitting. It now shows the first price being typed from an invoice and
  says each price is typed once. (2) A price was taken "from the delivery note"; prices are on the invoice.
  (3) A delivery page said "Ordered: …" as if PrepLedger knew the order; it now says "We normally get".
- **Requirements and sums (5 must-fix, all fixed).** Two GP% figures were a tenth of a point out against the
  pennies shown; two buttons led to pages that contradicted them; the "next day" page hid a GP it could
  have shown.
- **Smaller fixes:** cell wording on the matrix changed from "Not checked" to "Not known" and the row tag to
  "ASK STAFF: allergens not fully known"; the empty-cell key reworded so the words "free from" appear
  nowhere on the board; a green tick beside allergens removed; kitchen words ("cost for 4 portions", "GP so
  far"); dish letters removed; a dish that was already red before the butter rise added, because a real
  menu has one; the fishmonger example changed from whole fish (no label) to a tub of cooked prawns.

Flagged and left for Tom, because only he can say:

- Does the commis or the head chef read the label, and when? The board has the swap marked at 07:40 and
  the label read at 15:10, so two dishes go through lunch marked "ask staff". What does a kitchen do with
  those dishes in the meantime: take them off, or tell the floor?
- Is a swap usually a one-off (the usual brand is back next week) or permanent? What about the sauce
  already made from the old tub?
- Would front of house trust and use a sheet where an empty cell means "nothing entered" and not "none"?
  Most kitchens' sheets are ticks and blanks. (Also a question for a food-law professional; see Q19, Q21.)
- A real delivery is twenty or thirty lines, not five. Would the person at the door go through them, or
  should the question be asked only about things in a tub, packet, jar or tin?
- Who types in the invoices, and when: the chef, or whoever does the books?
- How many dishes are on a real menu, and how are specials handled? Eight dishes fit one sheet; forty will
  not.
- Is "since last week" the right comparison for "this week", or "since the menu was priced"?
- The made-up menu prices and ingredient prices look low to the kitchen expert for December 2026, and the
  GP figures too tidy *(general knowledge, not checked)*. Tom can say what looks wrong.

Flagged and not yet done (small; for the next round or the plan):

- The time recorded for a label entry should be the moment it is saved, not when the page was opened.
- What happens to a sheet printed in the few minutes when an entry can still be undone.
- "The label lists none of the 14" should read the answer back before saving.
- A sheet already printed cannot be marked as out of date; the design relies on the date line and on a
  prompt to reprint.
- A supplier changing a product's recipe under the same name and code is not caught by anything on the
  board. A periodic "re-read this label" prompt was suggested.
- There is no place to record a "may contain" statement from a label (Q20, undecided).
- Three more questions for a food-law professional were written by `allergen-information-expert` (the
  empty-cell wording, the column names, and how long a superseded sheet may stay in use).

### What Tom said (2026-12-12, after clicking through all four journeys)

> "I've clicked through all four. Yes, this is the product I mean. Journey 2 is the one, that's exactly the
> morning I described, and the 'this week' page with the reason at the top is what I'd want to open."

What looked wrong to him on screen:

> "On the printed matrix page the words break in the middle ('Cont ains', 'Whe at') and at tablet width the
> right-hand allergen columns run off the edge, so I couldn't see all 14."

His answers to the four questions the kitchen expert raised:

1. Who reads the label, and when: "Realistically the commis marks it and I read the label before lunch
   service, not at 3pm. If I haven't, those dishes are 'ask the chef' and front of house comes to the pass."
2. Would front of house use a sheet where an empty cell means "nothing entered": "Front of house would use
   it, but they'd want a key at the bottom saying what an empty cell means."
3. Would the person at the door go through the delivery: "Ask only about things in a tub, packet, jar or
   tin. Nobody will go through thirty lines at the door."
4. The made-up prices: "Prices are a bit low but it doesn't matter for a mock-up."

And: "One round of changes is enough, then I'm happy to move on."

### The one round of changes (made 2026-12-12, after Tom's review)

- The matrix on all four pages was rebuilt to fit: fixed column widths, column names written vertically in
  full, no word allowed to break, and shorter cell words ("Yes" for present, as the FSA's own example
  matrix uses; the cereal or nut by name; "Yes, old tub"; "Not known").
- The label is now read at 11:15, before lunch service; the sheet printed while it is unread is timed
  09:30. The tag on the affected dishes reads "ASK THE CHEF before taking the order: allergens not fully
  known", and the board says front of house comes to the pass.
- A boxed "Key" sits under the table on every matrix page, with the empty-cell line first.
- The door question asks only about things in a tub, packet, jar or tin, and says that fresh and loose
  items are not asked about. On the fishmonger's delivery only the tub of prawns is asked about.
- The reason (butter up 20%) is the first thing on both "this week" pages.

`allergen-information-expert` re-read the changed pages and returned "no must-fix findings", and counted
14 cells under 14 headings in every row on all four matrix pages. It suggested wording changes that were
not made in this round and go to the plan: say in the key that "Yes" means the allergen is in the dish as
entered; tie "old tub" to the mayonnaise and give an action; say that any cell in an "ask the chef" row may
be incomplete; start the tag with "Staff:" so a customer does not think it is addressed to them; and widen
"tub, packet, jar or tin" to "anything with a printed label", because bottles, bags and trays are missed.

**Checked by Tom:** nobody on the team could open the pages in a browser, so the two display faults were
fixed by calculation. Tom then reopened the matrix himself: "I reopened the matrix at tablet width: all 14
columns fit now and no words break. That's fixed." (2026-12-12). He did not say whether he looked at the
print preview; the print views may run to two sheets and that is still unchecked.

On the specialist's point that "tub, packet, jar or tin" misses bottles, bags and trays, and that bread,
pastry and sausages get no prompt, Tom said: "Good catch on bottles and bread, leave it as an open
question." It is Q30 in the requirements.

## Decision

**Under the rule: "yes, this is it."** Tom clicked through all four journeys on his own and said "Yes,
this is the product I mean", named journey 2 as the heart of it and the "this week" page as what he would
open. He did not stop at any screen unsure what it wanted, and did not say "that's not how it works" about
the main step of any journey.

Two qualifications, stated plainly:

- The rule said "nothing more than wording changes". He asked for more than wording: two display faults on
  the matrix, and three corrections to how journeys 2 and 4 work (the label is read before lunch, not
  mid-afternoon; unread means "ask the chef" at the pass; the door question covers only tubs, packets,
  jars and tins). None of these touched the main step of a journey, and all were made in the one round he
  asked for. A strict reader could call this "yes, with corrections".
- The experiment's second half, whether a first customer could find their way through, is answered only
  for Tom, who knows what the product is for. Whether a chef seeing it cold can follow it, and whether a
  commis would really mark a swap or tap "nothing different", is not answered.

## What it changes

- **Roadmap:** all four journeys go in as drawn. Journey 2 (a swap made hard to miss) is the one Tom cares
  about most and is what no competitor near the price was found to do
  (`research/2026-12-12-competitor-handling-of-core-tasks.md`), so it should come early.
- **Requirements** (recorded by `product-manager` in `requirements/main_prd.md`, each with an acceptance
  criterion): new ALG-03 (a swap is marked when the delivery is booked in; dishes using it show as
  unconfirmed until the label is entered), ALG-04 (the door question covers only tubs, packets, jars and
  tins), ALG-05 (until the label is entered the dishes are "ask the chef"), ALG-06 (a key at the foot of
  the matrix says what an empty cell means), ALG-07 (all 14 columns visible together at tablet width and in
  print, no word broken), COST-04 (the owner's "this week" page on a phone, reason at the top); COST-03
  reworded (amber from the target up to 3 points above it; red below).
- **Open questions:** Q8 answered in principle; Q3 and Q4 answered in part; Q2's amber detail answered.
  New: Q30 (does "tub, packet, jar or tin" leave a gap for bread, pastry, sausages and bottled sauces),
  Q31 (what happens when the usual product comes back, and to sauce already made), Q32 (who types invoices),
  Q33 (menu size and specials on the matrix), Q34 (can a chef who is not Tom follow it).
- **Shown on the board, not objected to, not confirmed** (stay open): every exact wording on screens and on
  the sheet; a dish showing both products' allergens while the old tub may be in use; the "Nothing
  different today" shortcut; the date, time and "tell our staff" line on the printout; the column names;
  first-time set-up; yield as a percentage; typed prices first with invoice photos later.
- **Follow-up experiment worth running before journey 2 is built:** Tom hands the board on a tablet to one
  or two chefs and a commis who have not seen it, and watches where they stop (Q34). It costs nothing and
  uses no real data.
- **Questions for a food-law professional** raised by the reviews (worded in full in
  `research/2026-12-12-allergen-matrix-rules.md` and the review notes above): whether an empty cell
  explained by a key is acceptable; whether column headings must use the Annex II names; whether plain
  "Yes" in a cell is sufficient; whether "ask the chef" is an adequate interim means; how long a
  superseded sheet may stay in use.
