# PrepLedger: product requirements

**Status:** First draft, written 2026-12-06 from the set-up conversation. Updated 2026-12-12 after the first
research stage (four notes in `research/`): sections 5, 7, 9 and 10 now carry what was found. Section 1 is
unchanged. Still not reviewed line by line by Tom, and Tom has not yet seen the findings. Everything marked
"Recommended" or "Proposed" is research or the product manager's suggestion, not a decision; it waits for Tom.
**Update, 2026-12-12 (Tom, 2026-12-12):** Tom has now seen the research summary and answered Q2, Q6 and Q12,
accepted a working figure for Q7, and deferred Q26, Q28 and the paid invoice-reading test (Q1). Those are the
only decisions; everything else marked "Recommended" or "Proposed" still waits for Tom. ("Tom has not yet seen
the findings" above was true when written and is kept.)
**Update, 2026-12-12 (later, Tom, 2026-12-12):** Tom reviewed the mock board (`design/product-vision/`,
record in `experiments/product-vision/README.md`): "Yes, this is the product I mean." He confirmed the shape
of the supplier-swap check, the owner's "this week" page and the amber and red rule, and wanted a key on the
matrix and two display faults fixed. Six requirements added (ALG-03 to ALG-07 and COST-04) and COST-03,
ALG-01 and ALG-02 annotated (see the change log), each with a priority marked "proposed". Q3 and Q8 answered in principle,
Q2 and Q4 and Q9 and Q19 part-answered, Q30 to Q34 added. What the board showed and Tom did not object to is
**not** thereby confirmed; it is listed under the table in section 5. Section 1 is unchanged.
How each thing is known is marked as in the research notes: *read* (on the primary source), *excerpt* (a
search summary, page not seen), *general knowledge* (not checked), *suggestion* (a specialist's own idea, no
source).
**Update, 2026-12-12 (roadmap consultation):** eleven requirements were added in a second table in section 5
(ACC-01 to ACC-03, ALG-08 to ALG-10, RCP-02, COST-05, OPS-01, PAY-01), each marked as proposed from the
consultation and not yet seen or agreed by Tom. Five questions added (Q35 to Q39). Section 1 is unchanged.
**Update, 2026-12-12 (roadmap approved, Tom, 2026-12-12):** the roadmap at `requirements/roadmap.md` was
approved on 2026-12-12 ("With those recorded, I approve the roadmap."). Tom approved the order of the four
stages and five decisions about it, recorded in sections 3, 5, 8, 9 and 10 and in the change log. The eleven
requirements from the roadmap consultation stay "proposed". Section 1 is unchanged.
**Owner:** `product-manager`. Tom's guidance in section 1 overrides everything else in this
document and is changed only by Tom.

## 1. Guidance from the founder

In Tom's words, 2026-12-06:

> It's called PrepLedger. Independent restaurants in the UK have no idea what each dish actually costs them.
> The chef types in the recipes once, supplier prices get updated when invoices come in, and it shows the
> margin on every dish and flags when a price rise has wrecked one. It also keeps the allergen matrix up to
> date and printable, because that's the thing that keeps me up at night. The chef uses it, usually on a
> tablet in the kitchen; the owner pays. I want 200 restaurants paying about £30 a month within a year. And
> I need to keep the running costs down, I'm paying for this myself.

Tom has been a chef for fifteen years. What they said about the trade:

- "We say GP, gross profit, and we talk in GP percent, not 'margin'. 'Yield' is what's left after trimming:
  a kilo of whole fish is not a kilo of fillet. 'Covers' are customers served."
- "A supplier swaps a product, a different brand of stock or mayonnaise turns up, the allergens are
  different and nobody updates the matrix. And prices creep: butter goes up twenty percent and you find out
  at month end."
- "The costing tools I've tried want everything entered perfectly before they show you anything, and
  they're built for chains with a head office."

Rules Tom stated or agreed at set-up:

1. Keep the running cost down. Every plan says what it adds to the monthly bill, and nothing that costs
   money is switched on without Tom's yes. (founder, 2026-12-06)
2. Use the kitchen's words on every screen: GP and GP percent, never "margin"; yield; covers.
   (founder, 2026-12-06)
3. Show something useful from whatever has been entered so far. The product never demands that everything
   is entered perfectly before it shows a costing, and it is built for one independent site, not a chain
   with a head office. (founder, 2026-12-06)
4. The exception to rule 3 is allergens: a matrix is never shown or printed as complete while any
   ingredient in it has allergens that are unknown or unconfirmed. It says which dishes are unconfirmed.
   (agreed at set-up, 2026-12-06)
5. PrepLedger never says a dish is "free from" an allergen, and never says a restaurant is "compliant". It
   shows what is in the dish according to what the restaurant entered. (agreed at set-up, 2026-12-06)
6. Real restaurants' recipes, supplier prices and invoices never appear in tests, experiments or examples.
   Made-up data only. (agreed at set-up, 2026-12-06)

## 2. What it is

PrepLedger is a recipe costing and allergen matrix tool for independent restaurants in the UK. The chef
enters the recipes once; supplier prices are updated as invoices come in; the product shows the GP on every
dish, flags a dish when a price rise has damaged its GP, and keeps a printable allergen matrix up to date.
The problem it solves is that an independent restaurant does not know what each dish costs it, and that its
allergen matrix goes out of date when a supplier substitutes a product.

## 3. The goal

200 restaurants paying about £30 a month within a year of the set-up conversation (so by December 2027),
with running costs kept low because Tom is paying for the product personally.

No target was given for the running cost itself. See open question Q7.

**Note, 2026-12-12 (roadmap approval, Tom, 2026-12-12):** the roadmap consultation judged that four stages
before self sign-up is tight against 200 paying restaurants by December 2027. Tom: "I know the 200 goal is
tight; leave it as the goal for now." The goal above is unchanged.

## 4. Who it is for

- **The chef** (from the founder). Uses PrepLedger, usually on a tablet in the kitchen. Wants to know what
  each dish costs and what GP it makes, and to trust the allergen matrix. What gets in the way today:
  recipes live in the chef's head and in a spreadsheet two years out of date; costing is done only when the
  menu changes; supplier substitutions change allergens without anyone updating the matrix; the tools tried
  so far want everything entered perfectly first.
- **The owner** (from the founder). Pays for it. Wants the dishes to make money. What gets in the way today:
  a price rise is discovered at month end. Whether the owner also uses the product, and what they would
  look at, was not discussed (open question Q3).

Not yet known: whether front-of-house staff or the restaurant's customers ever see the matrix on a screen,
or only on paper (open question Q4).

## 5. What it does

Requirements are added here as they are agreed. Each has an ID, a priority (`Must`, `Should`, `Could`) and
an acceptance criterion that can be tested.

| ID | Requirement | Priority | Acceptance criterion |
| :--- | :--- | :--- | :--- |
| RCP-01 | A chef can enter a recipe once: its ingredients and quantities, and how many portions it makes. | Must | To be defined (Q5: yield, sub-recipes and units are not yet specified). **Proposed, 2026-12-12, awaiting Tom:** the criterion should cover sub-recipes (a stock used in six dishes), a unit chosen per ingredient (bought by the case, used by the gram) and yield, with a worked example from Tom. Competitors' pages show these as standard (competitor note, *read*); FoodCore speaks of "wastage %", not yield, so Tom must say which he means (Q5). **Split, proposed 2026-12-12 from the roadmap consultation (software-engineer); Tom has not yet seen or agreed it:** RCP-01 now covers ingredients, sub-recipes and portions (roadmap stage 1). Quantities, units and yield move to RCP-02 (stage 2), in the second table below. The sub-recipe and portions parts of the note above stay with RCP-01; the unit and yield parts of it go with RCP-02. The criterion for yield stays open on Q5. |
| COST-01 | A supplier price can be updated when an invoice comes in. | Must | To be defined (Q1: typed in by a person, read from the invoice automatically, or both). **Proposed, 2026-12-12, awaiting Tom:** write the criterion for typed entry first, with a person confirming any price before it changes a costing, and a worked example from Tom (pack price, pack size, resulting cost per unit). Reading from a photo or PDF stays out of this criterion until Q1 is decided. |
| COST-02 | Every dish shows its cost and its GP, in pounds and as GP percent, using the latest prices. | Must | To be defined (Q6: the exact GP sum, including how VAT and yield are handled). **Proposed, 2026-12-12:** the criterion must also say what a dish shows when some ingredients have no price yet (rule 3), naming what is missing. No competitor page says what it shows in that case (competitor note, *read*; nobody tried the products). Worked example from Tom still needed. **Q6 answered (Tom, 2026-12-12): "GP is per portion on the selling price with VAT taken off, that's right."** So GP per portion = selling price per portion without VAT, minus cost per portion; GP percent = GP per portion divided by the selling price without VAT. **Proposed acceptance criterion, 2026-12-12, still Proposed until a plan is approved; all numbers are made up and the VAT rate and the example dish are the product manager's, not Tom's (Tom to replace with his own example):** Given a dish of 4 portions, selling at £14.40 a portion with VAT at 20% (so £12.00 without VAT); ingredient A bought as a 2 kg pack at £10.00, 1.2 kg used in the batch (£6.00); ingredient B bought as a 1 kg pack at £6.00, 800 g used (£4.80); no trimming loss in this example. When the dish is viewed, then cost per portion is £2.70 (batch £10.80 divided by 4), GP per portion is £9.30 and GP percent is 77.5%. Given a third ingredient in the recipe (20 g of parsley) with no price yet, when the dish is viewed, then the same figures are still shown, marked as partial, with "parsley: no price" named on the dish (rule 3); nothing blocks. Still open: how yield enters the sum (Q5); which VAT rate applies to which dish and where it is set; whether a partial GP is shown as "at least" or "so far". |
| COST-03 | When a price rise has damaged a dish's GP, the dish is flagged. | Must | To be defined. **Q2 answered (Tom, 2026-12-12): "Wrecked means it drops below the target for that dish; 70% as the default is fine, but I'd want an amber warning within 3 points of the target too."** **Proposed acceptance criterion, 2026-12-12, still Proposed until a plan is approved; made-up numbers, continuing the COST-02 example (target 70%, selling price £12.00 without VAT, ingredient A £6.00, parsley unpriced):** Given the dish's target GP percent is 70% (the default) and ingredient B is £6.00/kg (dish at 77.5%), when the dish is viewed, then no flag. When B rises to £9.00/kg (800 g now £7.20; cost per portion £3.30; GP £8.70; 72.5%), then the dish shows amber (within 3 points of the target). When B rises to £12.00/kg (£9.60; cost per portion £3.90; GP £8.10; 67.5%), then the dish shows red (below the target). In the amber case the guess is that "within 3 points" means from the target up to 3 points above it; Tom did not say. Still open under Q2 (listed there). **Reworded, 2026-12-12 (Tom, 2026-12-12: "amber up to 3 points above target, red below it"):** the guess is now Tom's answer. Amber is when the dish's GP percent is at or above its target and no more than 3 points above it; red is when it is below the target. Same worked example, no numbers changed: at 77.5% no flag; at 72.5% amber; at 67.5% red. Two added checks, same dish (target 70%, made-up numbers): B at £10.00/kg (800 g is £8.00; batch £14.00; cost per portion £3.50; GP £8.50; 70.8%) shows amber, just above the target; B at £11.00/kg (800 g is £8.80; batch £14.80; cost per portion £3.70; GP £8.30; 69.2%) shows red, just below it, and is never amber. Not settled by Tom's words, and left open under Q2(b): a dish at exactly 70.0% (taken here as amber, because it is not below the target) and a dish at exactly 73.0% (amber or no flag). The criterion for those two exact points stays "To be defined" until Tom says. |
| ALG-01 | The allergen matrix (dishes against the 14 allergens the law lists) is kept up to date from the recipes and their ingredients. | Must | To be defined. Must satisfy rule 4 in section 1: never shown as complete while any ingredient is unconfirmed. Rule 4 wins over rule 3 here. **Proposed, 2026-12-12, for `allergen-information-expert` to confirm before it is final (allergen note; each item is tagged there as law, best practice, product rule or suggestion):** all 14 written out in full; a sub-recipe's allergens carry into every dish that uses it, for the dish as served (law, *read*); store which nut or cereal, not only yes/no (best practice, not law); a dish with any unconfirmed ingredient is shown as unconfirmed, and an empty cell is never read as "none" (product rule); absence is shown by a neutral empty cell with a legend, never a tick or cross (Q19). Where an ingredient's allergens are incomplete or a supplier swap is flagged, the ingredient and every dish using it show "unconfirmed" until the chef checks the label and confirms (Q8, proposed). **Update (Tom, 2026-12-12):** the swap case is now ALG-03 to ALG-05, and the key, column and wrapping points are ALG-06 and ALG-07. Where those and rule 3 could both apply, rule 4 wins. Still Proposed for `allergen-information-expert` to confirm before final. |
| ALG-02 | The allergen matrix can be printed. | Must | To be defined (Q4: layout, what is printed when a dish is unconfirmed, and whether the printout carries a date). **Proposed, 2026-12-12, awaiting Tom:** a printout is never marked complete while any dish is unconfirmed, and lists which dishes are unconfirmed (product rule). Suggestions only, no source requires them: the date and time printed and the restaurant's name; a short line that staff can give more detail and that the matrix reflects what the restaurant has entered (wording to be checked); keeping what each printed version said. Best practice (not law): a paper copy as backup to a screen. **Update (Tom, 2026-12-12):** front of house would use the printed sheet ("Front of house would use it"); the key at the foot is ALG-06 and the layout rule is ALG-07. The date, time and "tell our staff" line on the board's printout were shown and Tom did not object; not confirmed, still suggestions. **Note, 2026-12-12 (Tom, 2026-12-12: "Yes, leave 'may contain' out of stage 1 and say so on the sheet."):** in roadmap stage 1 the sheet does not record "may contain" and says so on the sheet. The acceptance criterion, when written, must cover this: given a printed sheet, then it carries a statement that "may contain" information is not recorded on it. The wording of that statement is not confirmed; any wording here is proposed and for `allergen-information-expert` to settle (Q20, Q38). The statement must not read as "free from" or "compliant" (rule 5). |
| ALG-03 | **Added (Tom, 2026-12-12): "the commis marks it".** When a delivery is booked in, whoever books it in (in Tom's kitchen, the commis) can mark a product "different brand today". From then, that ingredient and every dish that uses it, directly or through a sub-recipe (a tartare sauce made with the mayonnaise, used in three dishes), show as unconfirmed until the label has been read and its allergens entered. Nothing is guessed, and unknown is never shown as "none". PrepLedger does not find a swap itself; a person marks it. This is a design Tom confirmed on the board, not behaviour proven with real deliveries (assumption 2). | Must (proposed) | Made-up data: mayonnaise (tub) has egg and mustard entered; tartare sauce (sub-recipe) uses it; "Fish and chips" and "Prawn cocktail" use the tartare sauce; "Roast chicken" does not. Given a commis signed in, when they book in the delivery and mark the mayonnaise "different brand today", then the mayonnaise, the tartare sauce, "Fish and chips" and "Prawn cocktail" each show as unconfirmed, "Roast chicken" does not, and the matrix is not shown or printed as complete and lists the two dishes. When the head chef enters the label's allergens, then the unconfirmed marks clear for those dishes and the matrix shows what was entered. Given nobody marks the swap, then nothing changes (the product cannot know; see Q8 and the bad case under assumption 2). No role other than "someone signed in" is needed to mark; whether an entry can be undone, and who may clear the mark, are not decided. Rule 4 applies and wins over rule 3. For `allergen-information-expert` to confirm before final. |
| ALG-04 | **Added (Tom, 2026-12-12): "Ask only about things in a tub, packet, jar or tin. Nobody will go through thirty lines at the door."** At booking in, the "different brand today" question is asked only about ingredients that are sold in a tub, packet, jar or tin. Fresh and loose items (loose vegetables, whole fish, fresh meat) are not asked about. Whether that leaves a gap (bread, pastry, sausages, bottled sauces) is not settled: Q30. | Should (proposed) | Made-up delivery of 12 lines: 5 are ingredients recorded as in a tub, packet, jar or tin (mayonnaise, stock cubes, wholegrain mustard, chopped tomatoes, tub of cooked prawns); 7 are fresh or loose (potatoes, carrots, onions, whole hake, chicken, lemons, parsley). When it is booked in, then the question is asked for the 5 and not for the 7. When the same 12 lines are booked in with an ingredient the chef has recorded as fresh or loose, then no question is asked about it. How an ingredient is recorded as tub, packet, jar or tin is for the plan. The wording of the question is not fixed. |
| ALG-05 | **Added (Tom, 2026-12-12): "the commis marks it and I read the label before lunch service, not at 3pm. If I haven't, those dishes are 'ask the chef' and front of house comes to the pass."** Until the label has been entered, every dish marked unconfirmed under ALG-03 shows, on the matrix on screen and on paper, as "ask the chef" for front of house, who go to the pass and ask. The mark stays until the label is entered; the clock does not clear it. That the head chef reads the label before lunch service is how Tom's kitchen works, not something PrepLedger can enforce; whether it reminds anyone is not decided (Q8). The exact words on screen and paper are not confirmed. | Must (proposed) | Made-up day: the mayonnaise is marked at 07:40; the label is not entered by 12:00. When front of house opens or prints the matrix at 12:00, then "Fish and chips" and "Prawn cocktail" are marked "ask the chef", the matrix is not shown as complete, and the two dishes are listed. When the head chef enters the label at 15:10, then both marks clear and the next print shows the entered allergens. Given the label is entered at 11:30, then the 12:00 print has no "ask the chef" marks for these two dishes. The mark must not read as a statement that a dish is safe or "free from" anything (rule 5). For `allergen-information-expert` to confirm before final. |
| ALG-06 | **Added (Tom, 2026-12-12): front of house "would use it, but they'd want a key at the bottom saying what an empty cell means".** The allergen matrix, on screen and printed, carries a key at the foot saying what an empty cell means. The key never says or suggests that an empty cell means none, absent, "free from" or safe. | Must (proposed) | Given any matrix with at least one empty cell, when it is shown or printed, then a key is at the foot of the matrix (on a printed matrix, on every sheet that carries a row of the matrix: a proposal, Tom did not say), and it says what an empty cell means in words that do not claim the allergen is not in the dish. The key does not use "free from" or "compliant" anywhere. The wording is not confirmed; see the note under this table. For `allergen-information-expert` to confirm before final. |
| ALG-07 | **Added (Tom, 2026-12-12), both reported as faults on the board: "on the printed matrix page the words break in the middle ('Cont ains', 'Whe at') and at tablet width the right-hand allergen columns run off the edge, so I couldn't see all 14."** All 14 allergen columns are visible together, with no sideways scrolling, at tablet width on screen and on the printed sheet. No word anywhere in the matrix (headings, dish names, cells, key) is broken in the middle; lines may wrap only between words. | Must (proposed) | On screen at 768 px and at 1024 px wide (portrait and landscape of a common tablet; Tom gave no width, so these are the product manager's choice and need Tom or Q9), when the matrix is opened with the 14 columns, then all 14 headings and the cells under them are on screen without scrolling sideways. On the printed sheet (A4 on the board; paper size not confirmed), when printed or seen in print preview, then all 14 columns are on the sheet. In both, check every heading and cell: no word is split across two lines inside the word (for example "Contains" and "Wheat" stay whole). The criterion holds for whatever the column names turn out to be (Q21). If the names will not fit whole at a legible size, that is a finding for Tom, not a reason to break a word. |
| COST-04 | **Added (Tom, 2026-12-12): "the owner would open a 'this week' page on a phone"; "the 'this week' page with the reason at the top is what I'd want to open."** The owner can open a "this week" page on a phone. It shows which dishes went amber or red (COST-03) in the period, and puts the reason (which ingredient's price changed, from what to what) at the top, above the list of dishes. Answers Q3 in part. The period and what it is compared with are not decided: the board used Monday to Sunday and "since last week", shown and not objected to, not confirmed. | Should (proposed) | Made-up data, continuing COST-03 (dish target 70%): ingredient B typed in at £12.00/kg where it was £6.00/kg. "Dish X" goes from 77.5% to 67.5% (red) and "Dish Y", which uses less of B, goes from 77.5% to 72.5% (amber); "Dish Z" does not use B and does not change. When the owner opens "this week" on a phone 390 px wide, then the first thing on the page is the reason (B up from £6.00 to £12.00 a kg), then Dish X as red with 67.5% and Dish Y as amber with 72.5%; Dish Z is not listed as changed; nothing needs sideways scrolling. Given no dish has gone amber or red in the period, then the page says so and does not show an empty list. Whether the owner is told without opening the product (a message) is not decided (Q2(d)). Adds no running cost by itself; the plan must say what the page adds. |

### Added 2026-12-12 from the roadmap consultation (all proposed; Tom has not seen them)

**Roadmap approved 2026-12-12 (Tom, 2026-12-12): these eleven stay "proposed".** Tom approved the order of
the stages and saw these only in summary; they are confirmed or changed in each stage's plan.

The roadmap consultation of 2026-12-12 found things the specialists said must exist that had no requirement
ID. They are in this second table because three of them need new prefixes: `ACC-` (who may sign in and do
what), `OPS-` (running the product) and `PAY-` (taking payment). The `ALG-`, `RCP-` and `COST-` rows are kept
here so that all eleven are read together. Every priority is a proposal. Nothing here is agreed; the order is
the roadmap's and then Tom's. Not yet done: `allergen-information-expert` has not confirmed ALG-08 to ALG-10
(or the ALG-related parts of ACC-01); `restaurant-kitchen-expert` has not seen ALG-10, ACC-01 or RCP-02;
`business-strategist` has not seen PAY-01 or the running cost of ACC-, OPS- and ALG-09. All made-up names and
numbers below are the product manager's, for Tom to replace with his own (rule 6).

Conflicts and overlaps to settle, not left standing:

- **ACC-01 and ALG-03.** ALG-03 says no role beyond "someone signed in" is needed to mark a swap and leaves
  open who may clear the mark. ACC-01 proposes: a commis may mark, only the head chef may clear (by entering
  the label's allergens). If Tom agrees ACC-01, ALG-03's "who may clear the mark" is answered by it.
- **ACC-01 and Q32 (who types the invoices).** If a commis cannot see prices, a commis cannot type an
  invoice. COST-05 records "who typed it". Q32 and ACC-01 have to be answered together.
- **ALG-10 and rule 3 / rule 4.** ALG-10 shows a matrix from part of the menu, in the spirit of rule 3. Rule 4
  wins: a matrix covering part of the menu is never presented as complete, and any unconfirmed ingredient
  among the dishes it does cover is still marked unconfirmed (ALG-03, ALG-05).
- **ALG-08 and ALG-01.** ALG-01 keeps allergens "from the recipes and their ingredients". ALG-08 records them
  against the bought product (a brand's tub, not the word "mayonnaise"), with the specific cereal or nut. A
  swap then means a different bought product under the same recipe line. The plan must keep the two
  consistent.
- **COST-05 and COST-01.** COST-01 says a price "can be updated". COST-05 says an update adds a dated entry
  and never overwrites. They are the same requirement seen from two sides; COST-01's criterion, when written,
  must use COST-05's.

| ID | Requirement | Priority | Acceptance criterion |
| :--- | :--- | :--- | :--- |
| ACC-01 | **Proposed 2026-12-12 from the roadmap consultation (security-engineer). Tom has not yet seen or agreed it.** Each person signs in as themselves on the shared kitchen tablet (for example by picking their name and entering a PIN), and what they may do depends on their role: a commis can mark a swap; only the head chef can enter, change or clear an ingredient's allergens; the owner's role (stage 3) can see prices and a commis cannot. One site only: no head-office or group roles are implied (section 1). | Must (proposed) | Made-up people at one restaurant: Sam (commis), Alex (head chef), Jo (owner, stage 3). On the shared tablet Sam picks his name and enters his PIN. Given Sam signed in, when he marks the mayonnaise "different brand today" (ALG-03), then it is accepted and recorded as Sam's. When Sam tries to enter, change or clear the mayonnaise's allergens, then it is refused, and it is also refused when the request is sent to the server directly without using the screen. Given Alex signed in, when he enters the label's allergens, then it is accepted and recorded as Alex's. Given Sam signed in, when he opens any screen, then no price is shown to him. Given Jo signed in, then prices are shown. Given a wrong PIN, then nobody is signed in. Not decided (Tom, and `restaurant-kitchen-expert`): PIN length and how many wrong tries lock it; how long a tablet stays signed in when left; whether costs and GP, which would let a commis work out a price, are hidden from a commis too; what a sous chef or other roles may do; who may add or remove a person (ACC-03); what happens when the chef and the owner are the same person (not yet asked: Q3). Adds no running cost by itself if it uses the sign-in already provisionally chosen (section 10); the plan must say if it does not. |
| ACC-02 | **Proposed 2026-12-12 from the roadmap consultation (security-engineer, gcp-architect). Tom has not yet seen or agreed it.** One restaurant's dishes, allergens, prices and records can never be read or changed by another restaurant. This is checked on the server, not only on the screen. | Must (proposed) | Made-up restaurants "Restaurant A" and "Restaurant B", each with a dish, an allergen entry, a price and a printed-sheet record. Given a person signed in at A, when they ask the server directly (not through any screen) for B's dish, allergen entry, price, history or printed-sheet record by its identifier, then nothing of B's is returned. When they try to change or delete any of those of B's, then it is refused and B's data is unchanged afterwards. When they open any list, search or print at A, then nothing of B's appears in it. The same checks pass with B and A swapped. The test is run by sending the requests to the server, not by clicking, because the screen would not offer B's data anyway. |
| ACC-03 | **Proposed 2026-12-12 from the roadmap consultation (security-engineer). Tom has not yet seen or agreed it.** When a person is removed, they lose access within minutes even on a tablet still signed in. Any look at a restaurant's data by PrepLedger's own administrators is recorded. | Must (proposed) | Made-up: Sam is signed in on the kitchen tablet, which stays on. At 10:00 Alex removes Sam. Given "within minutes" is taken as 5 minutes (the number is the product manager's guess, for Tom and `security-engineer` to set), when Sam acts on the tablet at 10:05, then every action is refused and the screen asks for a sign-in he can no longer complete. Given a PrepLedger administrator opens Restaurant A's data at 14:20, then a record exists saying who, which restaurant, when and what they opened; the administrator cannot edit or delete that record. Not decided: who may remove a person (the head chef, the owner, both); whether the restaurant can see the administrator record; how long it is kept; who counts as an administrator (today, Tom and anyone Tom gives access to). |
| ALG-08 | **Proposed 2026-12-12 from the roadmap consultation (security-engineer, allergen-information-expert). Tom has not yet seen or agreed it.** Every allergen entry or change, every swap mark and every clearing of one is kept as a record of who and when with the old and new value, and cannot be edited or deleted through the app. Allergens are recorded against the bought product, with the specific cereal or nut. | Must (proposed) | Made-up bought product: "Brand X mayonnaise, 5 litre tub", with egg and mustard entered by Alex on Monday 08:10. On Tuesday 07:40 Sam marks it "different brand today". On Tuesday 11:30 Alex enters a new product, "Brand Y mayonnaise, 5 litre tub", with egg only, and clears the mark. Then the history shows three records: Alex, Monday 08:10, old value empty, new value egg and mustard; Sam, Tuesday 07:40, mark set; Alex, Tuesday 11:30, old and new values and mark cleared. No screen offers to edit or delete a record, and a direct request to the server to edit or delete one is refused. Specific cereal or nut: made-up "Brand Z breadcrumbs" is recorded with cereals containing gluten: wheat (not just "gluten"), and "Brand Q praline" with nuts: hazelnut (not just "nuts"). Proposed, for `allergen-information-expert` to confirm: an entry that names the group but not the specific cereal or nut is treated as unconfirmed, so the matrix is not shown or printed as complete (rule 4). Not decided: how long records are kept (storage only grows, Q24); what happens to a removed person's name in old records (Q13). |
| ALG-09 | **Proposed 2026-12-12 from the roadmap consultation (security-engineer, allergen-information-expert). Tom has not yet seen or agreed it.** An exact copy of what each printed sheet said is kept, with who printed it and when. | Must (proposed) | Made-up day, continuing ALG-05: Alex prints the matrix at 12:00 with "Fish and chips" and "Prawn cocktail" marked "ask the chef". At 15:10 he enters the label and prints again. Then two copies exist: the 12:00 one still shows exactly what it said (the two dishes marked, the key, the date and time, every cell), with "printed by Alex, 12:00"; the 15:10 one shows what it said then. The 12:00 copy is not changed by the later entry. No screen or direct request can edit or delete a copy. Printing the same matrix twice makes two records. Not decided: how long copies are kept and the storage they add to the monthly bill (Q24; Tom's yes before anything that costs money is switched on, rule 1); whether a record means "print was pressed" or "paper came out" (the product can know only the first). |
| ALG-10 | **Proposed 2026-12-12 from the roadmap consultation (restaurant-kitchen-expert). Tom has not yet seen or agreed it.** A matrix can be shown and printed for the dishes entered so far. It is headed with how many of the menu's dishes it covers (for example "5 of 22 dishes") and lists the dishes not yet entered. It is never presented as the whole menu. Rule 4 wins over rule 3: the matrix is never shown or printed as complete, and unconfirmed dishes among those covered are still marked unconfirmed. | Should (proposed) | Made-up menu of 22 dishes, of which 5 are entered. When the matrix is opened, then it is headed "5 of 22 dishes", shows rows for the 5, and lists the other 17 by name as "not yet entered". The 17 have no cells at all (an empty cell would read as "nothing in it"). Printed, the sheet carries the same heading and list and the key (ALG-06). Given all 5 entered dishes are confirmed, then the sheet is still not marked complete, because 17 are not entered. Given one of the 5 has an unconfirmed ingredient, then it is also listed as unconfirmed (ALG-03, ALG-05). Not decided: how PrepLedger knows the menu has 22 dishes (the chef lists the names first? the count is related to Q33); whether a partial sheet may be given to customers or only used inside the kitchen and by front of house. For `allergen-information-expert`: does a sheet that lists most dishes help or mislead alongside the "ask staff" notice? The words "5 of 22" are an example, not confirmed wording. |
| RCP-02 | **Proposed 2026-12-12 from the roadmap consultation (software-engineer). Tom has not yet seen or agreed it.** Quantities, units (bought by the case, used by the gram) and yield can be added to a dish that was first entered as a list of ingredients, without entering the dish again. RCP-01 covers ingredients, sub-recipes and portions (roadmap stage 1); RCP-02 covers quantities, units and yield (stage 2). | Must (proposed) | Made-up dish "Fish pie", entered first as three ingredients (hake, potatoes, double cream) with no quantities, and with allergens entered for the products. When the chef later adds quantities, then the dish keeps its name and its place in the matrix, the ingredients and their allergens are unchanged, and nothing is typed in again. Unit example: double cream is bought as a case of 6 x 1 litre at £18.00 (6,000 ml, £0.003 an ml) and used by the millilitre; given 200 ml in the dish, the cream costs £0.60. Before the quantities are added, the dish shows what it can with the missing quantities named (rule 3, COST-02); nothing blocks. **Yield: criterion left open on Q5.** Tom has not said whether he means yield or wastage %, nor given a worked example; no criterion is written for it until he does. |
| COST-05 | **Proposed 2026-12-12 from the roadmap consultation (software-engineer, gcp-architect). Tom has not yet seen or agreed it.** Every price is kept as a dated entry with the pack price, the pack size and who typed it, and is never overwritten, so that a dish's cost on an earlier date can be shown. | Must (proposed) | Made-up numbers, continuing COST-02 and COST-03 (dish of 4 portions, selling price £12.00 a portion without VAT; ingredient A a 2 kg pack at £10.00, 1.2 kg used, £6.00; ingredient B 800 g used; no trimming loss, yield being open on Q5; parsley unpriced). Ingredient B: on 1 December Sam types a 1 kg pack at £6.00; on 8 December Alex types a 1 kg pack at £12.00. Given the dish is viewed as at 5 December, then B is £4.80, cost per portion £2.70, GP per portion £9.30, GP percent 77.5%. Given it is viewed as at 9 December, then B is £9.60, cost per portion £3.90, GP per portion £8.10, GP percent 67.5%. Both entries are still in the history with pack price, pack size, who and when. A correction (£12.00 typed as £21.00 and fixed) adds a new entry; the mistaken one stays in the history, marked as superseded. Not decided (Tom): which date an entry carries, the day it is typed or the delivery or invoice date, since invoices arrive days late (assumption 1); this decides what "on an earlier date" means. Whether history shows to a commis follows ACC-01. Storage grows with every price typed (Q24). |
| OPS-01 | **Proposed 2026-12-12 from the roadmap consultation (security-engineer). Tom has not yet seen or agreed it.** The data is backed up, and a restore has been carried out as a test before any kitchen relies on it. | Must (proposed) | Made-up restaurant with 3 dishes, 2 sub-recipes, a price history of 6 entries, 4 allergen records and 2 printed-sheet copies. When a backup is taken and restored into a separate, empty copy of the product, then every dish, price entry, allergen record (with who and when) and printed-sheet copy is there and the figures match what was in the original (for example the same GP percent for each dish as at the same date). The restore test is written down with its date, who did it, how long it took and what was compared. No restaurant other than Tom's own may use the product until one such test has passed, and the test is repeated when the way data is stored changes. Not decided: how often backups run, how long they are kept, how fast a restore must be, and what they add to the monthly bill; the plan must say, and nothing that costs money is switched on without Tom's yes (rule 1; Q25 is related). |
| PAY-01 | **Proposed 2026-12-12 from the roadmap consultation (product-manager, business-strategist). Tom has not yet seen or agreed it.** A restaurant owner can sign up, use a free trial and pay monthly through a payment service without Tom's help. Card details are handled only by the payment service and never held by PrepLedger. Roadmap stage 4; depends on Q15 (which payment service, and card or direct debit). | Should (proposed) | Made-up owner "Pat" at a made-up restaurant, using the payment service's test mode and a test card. Given Pat has had no contact with Tom, when Pat signs up, then a free trial starts and Pat can use the product. When the trial ends and Pat has set up payment, then the first monthly payment is taken and access continues. When Pat stops paying, then access ends as the terms say, and Pat's recorded data is kept as the terms say. After a test payment, a search of PrepLedger's stored data and logs finds no card number, expiry date or security code; only the payment service's reference for Pat. Not decided (Tom): trial length; whether a card is asked for up front; what happens to data when someone stops paying; invoicing and VAT (Q39). Adds to the monthly bill: the payment service's charge on each payment. No figure is known; the plan must find it, and nothing is switched on without Tom's yes (rule 1). |

**Confirmed by Tom, 2026-12-12, as a whole:** "I've clicked through all four. Yes, this is the product I mean.
Journey 2 is the one, that's exactly the morning I described." The four journeys (first dish costed in one
sitting; a swapped product marked at the door; an invoice typed in and dishes going amber or red; the
printed matrix used by front of house) are the shape of the product. This confirms the direction. It does not
confirm any screen or any wording on the board, apart from what ALG-03 to ALG-07 and COST-04 say. Journey 2 is
the one Tom cares most about, which bears on the order in the roadmap (the roadmap's order is Tom's decision).
Tom also said "One round of changes is enough, then I'm happy to move on": the two display faults (ALG-07)
are the changes he asked for.

**Shown on the mock board 2026-12-12; Tom did not object; not confirmed.** None of these is a requirement or
a decision yet, and the board's wording is the designer's guess, not Tom's:

- The exact wording on any screen or on the sheet: the cell texts "Yes", "Not known" and "Yes, old tub", the
  question asked at the door, the empty-cell sentence in the key, and the "ask the chef" words (Tom's own
  words were "ask the chef"; the board showed "ASK THE CHEF before serving: allergens not fully known" and
  "ASK STAFF").
- That, while the old tub may still be in use, a dish shows both products' allergens, and how a one-off swap
  ends (Q31).
- "Nothing different today" as a one-tap shortcut at booking in.
- The date, time and "tell our staff" line on the printout (ALG-02).
- The column names on the matrix (Q21) and "may contain" (Q20, no place for it on the board).
- How first-time set-up works (journey 1).
- Yield entered as a percentage (Q5).
- Typed prices first, with "photograph the invoice" as a later option (Q1): Tom saw it and did not object; he
  did not rule.
- Who types the invoices (Q32).
- How many dishes a menu has and how specials are handled (Q33).
- The Monday-to-Sunday week and the comparison "since last week" on the "this week" page (COST-04).
- Neutral empty cells instead of a tick or cross for absence (Q19).

What should happen when a supplier substitutes a product is the problem Tom described most strongly. They did
not describe a feature for it, so it is open question Q8 and not yet a requirement. Research on 2026-12-12
suggests the design should be "prompt the chef to check the label and confirm", not "PrepLedger finds the new
allergens itself" (see Q8 and riskiest assumption 2). That is a recommendation awaiting Tom; no requirement
has been added. **Update (Tom, 2026-12-12):** after seeing journey 2 on the mock board, Tom confirmed the
design in principle: the commis marks a swap when the delivery is booked in, every dish using the product
shows as unconfirmed until the label is read, and until then front of house are told to ask the chef. That is
now ALG-03 to ALG-05, with the door question limited by ALG-04. It is a confirmed design, not proven
behaviour: nobody has tried it with a real delivery or a chef who is not Tom (Q34), and the bad case, a
delivery booked in with nothing marked, is not answered by anything on the board.

## 6. Targets that apply to everything

- **Devices:** used "usually on a tablet in the kitchen" (from the founder). Which tablets, and whether it
  must also work on a phone or a desktop, is not known (Q9). Update (Tom, 2026-12-12): the matrix must show
  all 14 columns at tablet width (ALG-07), and the owner's "this week" page is opened on a phone (COST-04).
  Exact screen sizes and desktop are still open.
- **Region and language:** United Kingdom, English. Prices in pounds sterling. Update (Tom, 2026-12-12):
  England first (Q12).
- **Accessibility:** WCAG 2.2 AA.
- **Running cost:** to be kept low (from the founder). No figure set (Q7).
- **Speed, availability, and working without a connection:** not discussed. Kitchens often have poor
  Wi-Fi (general knowledge, not from Tom); whether PrepLedger must work offline is open question Q10.

## 7. Rules and standards that apply

Detail, sources and what was not confirmed are in `research/2026-12-06-domain-brief.md` and, for the
allergen rules, `research/2026-12-12-allergen-matrix-rules.md` (the allergen note). All read on the
primary source on 2026-12-06 unless marked. Entries marked "Update 2026-12-12" add what the allergen note
found; nothing earlier has been removed.

- **Assimilated Regulation (EU) No 1169/2011, Annex II** (legislation.gov.uk): the 14 allergens, with
  exceptions. The matrix's columns come from here. Update 2026-12-12: the FSA technical guidance, para 19,
  lists the 14 as "Cereals containing gluten", "Crustaceans", "Egg", "Fish", "Peanuts", "Soybeans", "Milk",
  "Nuts", "Celery", "Mustard", "Sesame seeds", "Sulphur dioxide and/ or sulphites", "Lupin", "Molluscs"
  (*read*, word for word). The FSA's own example matrix and icon template word several columns differently
  (for example "Eggs", "Gluten", "Treenuts"), so the FSA itself is not consistent (allergen note, section A2).
- **The Food Information Regulations 2014, regulation 5** (legislation.gov.uk), with separate regulations
  for Wales and Northern Ireland (listed by the FSA; not read): allergen information for non-prepacked food
  may be given by any means, including orally with a notice. Update 2026-12-12: England's regulation 5 was
  re-read and checked a second time (*read*, word for word). Paragraph (1): "by any means the operator
  chooses, including ... orally"; (3) and (4): if oral, a notice, menu, ticket or label must say details can
  be had by asking staff; (5): where given otherwise than as the retained EU rules provide, there must be "a
  clear reference to the name of the substance or product listed in Annex II". That is the legal floor for
  how an allergen is named on a matrix. Whether a heading such as "Gluten" meets it is not established
  (Q21). Scotland's regulation 5 has the same shape (*read*). Wales: only the heading was seen. Northern
  Ireland (SR 2014/223): not read.
- **Food Standards Agency, "Allergen guidance for food businesses"** (GOV.UK, updated 23 November 2026):
  the information must be provided for every item containing any of the 14 and kept up to date; a
  free-from claim is a guarantee. The page says the guidance will change following the UK-EU SPS agreement
  signed on 20 November 2026. Update 2026-12-12: the "will change" notice is still there (*read*, word for
  word) and gives no date. Section 3.5 says written information, supported by a conversation, "works best".
- **FSA "Food allergen labelling and information requirements: technical guidance"** (GOV.UK). Update
  2026-12-12: now read (the 2026-12-06 reading did not cover it). Page heading "Updated 3 November 2026", but
  its own text says it would be reviewed by December 2024 and its last revision-history entry is March 2025;
  it has no "will change" notice. Its rules for naming a specific nut or cereal apply to the ingredients lists
  of prepacked food; for non-prepacked food it sets no rule on chart column wording. Paragraphs 64 to 87 and
  the example matrix (Figure 2) were confirmed only through the reading tool's summary; check paragraph
  numbers by eye before quoting one in a plan.
- **Food Standards Agency, "Allergen Information for Non-Prepacked Foods Best Practice"** (GOV.UK): not
  legally required; says written information should be comprehensive, accurate and regularly reviewed, and
  that a digital format should have a backup. Update 2026-12-12: the page shows "Published 24 February 2025"
  (the domain brief's "5 March 2025" came from a search excerpt) and a next review date of September 2026,
  which has passed with no revision visible (*read*). Para 17: "You are not required by law to follow best
  practice guidance." Para 29: cover all 14. Para 32: for groups such as tree nuts and cereals containing
  gluten, give the specific nut or cereal. No FSA text found requires a date, version or "reviewed by" line
  on a matrix: a date on a printout is a suggestion, not a requirement (moderately sure; the page's Annex B
  example is an image and was not read).
- **UK-EU SPS agreement (food rules).** Update 2026-12-12 (*read*, second check): the government's list of
  legislation in scope (published 20 November 2026) includes Regulation 1169/2011; the entry does not say what
  changes. The one allergen change published is narrow: high-purity behenic acid derived from mustard seeds is
  exempt from mandatory mustard labelling, so emulsifiers made from it no longer need "mustard" in bold in an
  ingredients list. The same page says changes become legal requirements in Great Britain from 1 March 2028
  "except where explicitly stated otherwise". A line on "changes to allergen management requirements"
  (Commission Regulation (EU) 2021/382, hygiene rules) was seen only in a summary and the regulation was not
  read. A consultation on food and feed law is due to open "shortly" (FSA board paper, *read* first read
  only). Nothing published says the 14, their names or the "by any means" rule will change, but that silence
  is thin; the list of 14 cannot be treated as fixed for ever.
- **Owen's Law** (written allergen information made compulsory): not confirmed either way (search results only,
  *excerpt*). Do not say it is law and do not say it is not coming (allergen note, section C).
- **Precautionary ("may contain") labelling:** FSA best practice says it should only be used where an
  unavoidable risk of cross-contamination has been identified (*read*, word for word). The FSA's own PAL page
  was not read. Whether PrepLedger records it at all is open (Q20).
- **Prepacked for direct sale labelling ("Natasha's Law")** (GOV.UK): applies to food packed on site before
  it is ordered. Whether PrepLedger covers it is open (Q11).
- **Food Standards Scotland** guidance: Scotland has its own regulator and guidance (Q12). Update
  2026-12-12: the law for a restaurant's matrix is the same in effect (*read*). FSS ran a consultation on
  written allergen and ingredient information for non-prepacked food, opened 23 February 2026 and closed 17
  May 2026; no outcome is published (*read*). A search excerpt says the FSS board "agreed to create a
  presumption" of written plus verbal information; that is unconfirmed. FSS offers MenuCal free.
- **Erudus terms** (a licence, not a law; Erudus is the shared database of product allergens). Update
  2026-12-12: caterer access is for the customer's "internal business operations" and not "to provide services
  to third parties"; the terms "do not specifically address third-party software providers"; the last part of
  the terms was not read (*read*, partly). Legal effect for a product like this is a question for a
  professional (Q27).
- **The Calorie Labelling (Out of Home Sector) (England) Regulations 2021**: businesses with 250 or more
  employees only; not expected to apply to PrepLedger's customers.
- **UK data protection law** (ICO): PrepLedger will hold chefs' and owners' sign-in details. What the law
  requires of it has not been worked out and nobody on the team covers it (Q13). Update 2026-12-12: sending
  invoice files to a Google reading service raises a data question too: Document AI's invoice reader has no
  London or UK location (only "eu", "us" and others; *read*), and Google says Gemini endpoints "don't
  guarantee data residency" (*read*; London availability for the cheapest Gemini model not confirmed) (Q23).
  How long invoices must be kept is a question for an accountant; HMRC's six years for VAT records is from
  memory only (*general knowledge*, not checked) (Q24).

The allergen rules are owned by `allergen-information-expert`. That agent is not a lawyer.

## 8. Out of scope

Nothing ruled out yet.

Tom said what the product is not: it is not built for chains with a head office.

**Stage boundaries from the approved roadmap (Tom, 2026-12-12).** These are about order, not permanent
exclusions; each comes back in or stays out by a later decision of Tom's.

- **Roadmap stage 1:** costing and GP are out (Tom: "Yes, costing second. I'd have guessed costing first, but
  the point about the records not being addable later settles it for me."). "May contain" is out, and the
  sheet says so (Tom: "Yes, leave 'may contain' out of stage 1 and say so on the sheet."; see Q20).
- **Until the end of roadmap stage 2:** kitchens other than Tom's own are out. Tom: "Yes, my own kitchen
  first, beside the matrix I already keep." The first outside kitchens join as pilots (assumption 3).

## 9. Riskiest assumptions

Things that must be true for this to work and that nobody has checked yet. Each is a candidate for the
`run-experiment` skill, cheapest first.

| # | We are assuming… | If we are wrong… | Cheapest way to find out |
| :--- | :--- | :--- | :--- |
| 1 | A chef will get supplier prices from invoices into PrepLedger week after week, when the invoice arrives days after the delivery as a PDF or a piece of paper. | Prices go stale, the GP figures are wrong, and the product is the two-year-old spreadsheet again. | Tom times a chef typing the lines of ten invoices from three suppliers into a mock-up on a tablet (the invoices stay with the chef and do not go into this repository); separately, see what an invoice-reading service makes of made-up invoices laid out the same way. **Research 2026-12-12 (invoice note), partly narrows this:** the cost of reading invoices is now known, the accuracy is not. Google's Document AI invoice reader is about $0.10 an invoice (*excerpt*, not seen on Google's page), which is £3 to £8 a restaurant a month at 200 restaurants on our assumptions; Gemini reading is about £0.001 to £0.01 an invoice at list prices (*read*, token counts are estimates). Nobody has tried either on a UK supplier invoice; the chef-typing test above is unchanged and still the cheapest test. The paid Gemini test on made-up invoices is Tom's decision (Q1). **Deferred by Tom, 2026-12-12. Not done; nobody on the team is to do it without his say-so.** |
| 2 | ~~PrepLedger can find out that a supplier has substituted a product, and what the new product's allergens are, without the chef having to notice and type it in.~~ (Original wording, 2026-12-06. **Not supported by research, 2026-12-12:** Brakes and Bidfood do not publish a delivery note or invoice that names a swapped product by code or marks it as a substitute, and no published term lets PrepLedger use Erudus allergen data at a price we know.) **Reworded, 2026-12-12, awaiting Tom:** PrepLedger can make a swap hard to miss, and the chef, or whoever signs the delivery in, will check the label and confirm. **Tom, 2026-12-12 (mock board, journey 2): "Realistically the commis marks it and I read the label before lunch service, not at 3pm."** So in his kitchen the one who signs the delivery in marks the swap and the head chef reads the label. This is a design Tom confirmed, not a result: whether the marking is actually done, or tapped through, is still untested, and so is whether a chef who is not Tom can follow it (Q34). | The matrix goes out of date in exactly the way Tom fears, and PrepLedger gives false comfort. A prompt that is ignored or tapped through would give the same false comfort. | **What the research found** (supplier note): Brakes (*read*) and Bidfood (*read*, a third-party software guide, not Bidfood's own page) announce a swap to whoever has the login, before delivery, by email or online screen, not to whoever signs the delivery in. Brakes and Bidfood themselves say to check the packaging. A database tells you what the maker says, not that the box holds that product. Fairly sure nothing public settles it; low confidence that the real-world answer is "no", because no real delivery note or invoice was seen. **What would still test the reworded assumption:** (1) Tom's own Brakes and Bidfood paperwork (Q18); (2) a mock-up of the "anything different today?" check, tried by chefs and by whoever signs deliveries in, to see whether the check is done or tapped through (my suggestion); (3) one email to Erudus about the integration-partner route, which needs Tom's yes (Q26). Questions only Tom can answer from his paperwork: what the paper note shows on a swapped line, who sees the "alternative offered" message, how he finds out today, whether swaps can be switched off. |
| 3 | Owners of independent restaurants will pay about £30 a month for this, when one UK competitor charges £25 to £65 and Scotland's regulator gives away an allergen tool. | The goal of 200 paying restaurants is out of reach at this price or with this pitch. | Tom shows a one-page description with the price to ten owners they know and counts who asks to try it. **Price context, 2026-12-12 (competitor note, prices *read* on each vendor's page; nobody tried any product):** FoodCore Essentials £25, Growth £40, Pro £65 a month (ex VAT); costing is on Growth or a £5 add-on and the matrix on Pro or an £8 add-on, so costing plus matrix is at least £38 a month (£25 + £5 + £8, a sum from its prices). Kafoodle is from £60 (not £20; the £20 was a partner menu package, *excerpt*). Kitchen CUT's single-site plan is £75 a month (one user, 50 recipes). Prepsheets is €44.95. MenuCal is free from FSS (Scotland); whether it is usable in England is not confirmed. FoodCore's £25 plan already covers all 14 allergens, so the allergen half alone is a weak reason to pay £30; the case is GP plus allergens in one cheap tool (my judgement). The assumption itself, that owners will pay, is still untested. **Agreed shape of the first outside pilots (Tom, 2026-12-12): "Yes, first outside kitchens free with a named date to start paying, and I'll take the first payments by hand."** The first outside kitchens use PrepLedger free, with a named date from which they start paying about £30 a month; Tom takes the first payments by hand (Q15). The date and the number of pilot kitchens are not set. This shapes the test of the assumption; it does not settle it. |
| 4 | A chef will enter their recipes at all, and will get something useful back before every recipe and price is in. | Nobody gets past the first evening. | A clickable mock-up of entering one dish and seeing its GP, tried by three chefs on a tablet. **Research 2026-12-12 (competitor note):** no product at or under about £65 a month states, on its public pages, that it shows a useful costing from partly entered data (moderate confidence; the pages are thin and nobody tried them). So the gap is real on paper but unproven. A free 7-day FoodCore trial, no card, would show what it does with a missing price; it needs a sign-up, so Tom's yes (Q28). **The FoodCore trial: Deferred by Tom, 2026-12-12. Not done; nobody on the team is to do it without his say-so.** |
| 5 | The allergen rules will still look like today's when PrepLedger launches. | The matrix layout or what must be shown has to be reworked. | Read the list of legislation in scope of the SPS agreement and the FSA's follow-up guidance when it is published. **Research 2026-12-12 (allergen note): not disproved, not proved.** Read twice: the FSA "will change" notice is still there; 1169/2011 is on the in-scope list; the only allergen change published is the narrow mustard-derived additive one; changes become law in Great Britain from 1 March 2028; the best-practice guidance has not been revised and its September 2026 review date has passed. Nothing published says the 14, their names or "by any means" will change; the silence is thin, and a food-law consultation is due to open. Added to the test: re-read the FSA allergen page, the SPS pages and the new consultation before the matrix is planned and again before release. Owen's Law and Scotland's consultation outcome are not known. |

## 10. Open questions

| # | Question | Who can answer |
| :--- | :--- | :--- |
| Q1 | How does a price get from an invoice into PrepLedger: typed by the chef, read automatically from a PDF or photo, or both? Does a person confirm a price before it changes a costing? **Narrowed 2026-12-12 (invoice note). Recommended: typed in first, with a quick way to confirm a changed price; a person confirms every price before it changes a costing; "photograph the invoice" shown in the mock-ups as a clearly later option, behind an accuracy test; do not choose Document AI. Awaiting Tom.** Found: Document AI is about $0.10 an invoice (*excerpt*), over the working cost test (Q7), has no London location and is not covered by Google's spend cap (*read*). Gemini reading is cheap enough (about £0.001 to £0.01 an invoice, *read* prices, estimated token counts). Accuracy on real UK invoices (pack sizes like "6x1kg", credit notes, angled photos) is not known; reading cannot settle it. The test: 15 made-up invoices, pass mark at least 95% of lines fully right and every wrong line caught or flagged; about $1.60, needs a Google Cloud account with a card. Whether to run it is Tom's call; by default nothing is spent. **The paid invoice-reading test: Deferred by Tom, 2026-12-12 ("I'll look at those myself later"). Not done; nobody on the team is to do it without his say-so.** The rest of Q1 (typed first, a person confirms) is still awaiting Tom. | Tom, after an experiment |
| Q2 | What counts as a price rise having "wrecked" a dish: GP percent below a target, a fall of so many points, or something else? Who sets the target? **Answered in part (Tom, 2026-12-12): "Wrecked means it drops below the target for that dish; 70% as the default is fine, but I'd want an amber warning within 3 points of the target too."** So: a dish is flagged red when its GP percent drops below the target for that dish; the default target is 70%; an amber warning shows when it is within 3 points of the target. **Still open under Q2 (Tom did not say):** (a) does "within 3 points" mean only above the target (70% up to 73%) or also below it; (b) what happens exactly at 70% and at 73%; (c) who may change a dish's target, and whether a target can be set for a whole menu section as well as per dish; (d) where the flag appears (dish list, dish page, a weekly summary, a message) and whether anyone is told without opening the product; (e) whether a dish that is below target the day it is first entered is flagged the same way as one a price rise has pushed below (Tom's words were "drops below"); (f) whether a dish with a partial GP (missing prices) is flagged. **Update (Tom, 2026-12-12): "amber up to 3 points above target, red below it."** (a) is answered: amber is from the target up to 3 points above it, red is below it (COST-03). (b) is still open at exactly 70.0% and exactly 73.0%. (d) is part-answered: the owner sees it on the "this week" page (COST-04); whether anyone is told without opening the product is still open. (c), (e) and (f) are unanswered. | Tom |
| Q3 | Does the owner use the product, or only pay for it? If they use it, what do they need to see? **Answered in part (Tom, 2026-12-12): "the owner would open a 'this week' page on a phone"; "the 'this week' page with the reason at the top is what I'd want to open."** So the owner uses it, on a phone, to see which dishes went amber or red and why (COST-04). Still open: what else the owner looks at (if anything), and the period and comparison for "this week" (Monday to Sunday, "since last week" or "since the menu was priced"; the board showed the first, Tom did not object, not confirmed). Chef and owner being the same person in a small independent has still not been asked. | Tom |
| Q4 | Who reads the allergen matrix, and where: the chef, front of house, the customer; on paper, on a screen, or both? What must a printout show (date, unconfirmed dishes)? **Part-answered 2026-12-12 (allergen note, competitor note).** The law does not require a particular reader or a printed matrix; a matrix is one lawful way to give the information (*read*). **Recommended, awaiting Tom:** layout and wording as in the proposed ALG-01 and ALG-02 notes; the unconfirmed dishes listed on the printout; a date and time and the restaurant's name are a suggestion, no source requires them. Who reads it is still Tom's call. **Part-answered (Tom, 2026-12-12): "Front of house would use it, but they'd want a key at the bottom saying what an empty cell means."** So front of house reads the printed sheet, with a key at the foot (ALG-06). The sheet's meaning of an empty cell ("nothing entered", not "none") was in the question Tom was answering; the key's exact words are not confirmed. Still open: customers seeing it, the date and time and "tell our staff" line (shown, not objected to, not confirmed), and whether a sheet printed before a label was entered can be marked out of date. | Tom, `restaurant-kitchen-expert`, `allergen-information-expert` |
| Q5 | How are yield, sub-recipes (a stock used in six dishes) and units (bought by the case, used by the gram) handled? **Narrowed 2026-12-12 (competitor note, *read*):** sub-recipes, cost per gram from pack price and pack size, and units chosen per ingredient are standard at this price, so buyers will expect them. FoodCore adds a "wastage %", not a true yield. Still needed from Tom: does he want wastage % or yield (what is left after trimming, his word), with a worked example. | Tom, `restaurant-kitchen-expert` |
| Q6 | The exact GP sum Tom wants: per portion or per dish, selling price with or without VAT. **Answered (Tom, 2026-12-12): "GP is per portion on the selling price with VAT taken off, that's right."** Not covered by this answer and still open: how yield enters the sum (Q5), and which VAT rate applies to which dish. | Tom |
| Q7 | What monthly running cost is acceptable before there are paying customers, and per restaurant after? **Proposed working test, 2026-12-12 (invoice note): this is the coordinator's assumption, not Tom's figure. Recommended: under £3 per restaurant per month at 200 restaurants (£600 a month in all, 10% of the price), and under about £25 a month in all while there are 10 or fewer restaurants. Awaiting Tom to confirm or replace.** **Tom, 2026-12-12: "The £3 per restaurant running-cost limit is fine as a working figure."** So under £3 per restaurant per month is accepted as a WORKING figure, not a final limit. Tom did not mention the "about £25 a month in total with 10 or fewer restaurants" half; that stays the coordinator's assumption, unconfirmed. Estimates against it, from list prices and our own usage assumptions (several London prices not confirmed; the number of data reads a screen makes is the biggest unknown and needs measuring): typed-in design about £0 to £1 a month at 10 restaurants and about £3 to £41 at 200; with Gemini invoice reading about £0.50 to £9.40 at 10 and £13 to £226 at 200; with Document AI about £31 to £77 at 10 and £619 to £1,581 at 200. Even the top Gemini figure is under 4% of the £6,000 a month that 200 restaurants would pay. The account needs a card (Firebase Blaze), so a runaway bill is possible: see Q25. | Tom, `gcp-architect` |
| Q8 | What should PrepLedger do when a supplier substitutes a product? **Narrowed 2026-12-12 (supplier note), still Tom's call. Recommended: prompt the chef to check the label and confirm. When a delivery is entered and a line's product or brand differs from the recipe, or the chef marks "different brand today", that ingredient and every dish using it (a stock or mayonnaise sits in several) show "unconfirmed" until the chef checks the label and confirms or edits the allergens. Nothing is guessed or defaulted to "none". Do not build a plan that depends on a feed from Brakes, Bidfood or Erudus. Awaiting Tom.** Found: the swap is announced to whoever has the supplier login, before delivery; whether the paper note or invoice shows the new code is not published (*read*; no real note seen). No competitor at or under about £65 a month catches a swap's allergen effect in its public material; FoodCore's own advice is a manual six-step checklist; Kitchen CUT's supplier Gateway is the nearest, on a £75 plan, and works only for connected suppliers (competitor note, *read*; nobody tried them). Small local suppliers (butcher, fishmonger) are in no database (*general knowledge*). Original wording kept; this question stays open until Tom answers, and the design must also work for a junior who signs the delivery in (Q18). **Answered in principle (Tom, 2026-12-12), as a design, not as proven behaviour: "Realistically the commis marks it and I read the label before lunch service, not at 3pm. If I haven't, those dishes are 'ask the chef' and front of house comes to the pass."** PrepLedger prompts and a person marks and confirms; no feed. Now ALG-03 to ALG-05, with ALG-04 for what is asked at the door. Still open under Q8: what happens when the usual product returns and to sauce already made from the old tub (Q31); whether a swap's marking is actually done or tapped through (Q34); whether PrepLedger reminds the head chef before service; and Q18, which Tom did not answer. | Tom, after riskiest assumption 2 is tested |
| Q9 | Which devices must it work on? **Part-answered (Tom, 2026-12-12):** tablet in the kitchen (all 14 allergen columns visible at tablet width, ALG-07) and phone for the owner's "this week" page (COST-04). Exact sizes, whether the tablet is used in portrait or landscape, and desktop are not answered. | Tom |
| Q10 | Must it work with no internet connection in the kitchen? | Tom, `restaurant-kitchen-expert` |
| Q11 | Is prepacked for direct sale labelling in or out? **Recommended, 2026-12-12 (allergen note): leave it out of the first version. Awaiting Tom.** Not investigated further; a matrix does not satisfy that labelling rule (domain brief, *read* 2026-12-06). MenuCal offers those labels. FoodCore's £25 plan is said to cover labels (competitor note, not checked). | Tom |
| Q12 | Which part of the UK first? England, Wales and Northern Ireland share a regulator; Scotland has its own. **Recommended, 2026-12-12 (allergen note): England first. Answered (Tom, 2026-12-12): "England first."** Wales, Northern Ireland and Scotland were not ruled in or out; they come later and nothing has been added to Out of scope. England's and Scotland's law is the same in effect for a restaurant's matrix (*read*). Wales: only the regulation's heading was read. Northern Ireland: not read, and the SPS agreement treats it differently. Scotland: its regulator gives away MenuCal and has just consulted on written information, outcome unpublished. Whether MenuCal is usable in England is not confirmed (the GOV.UK page names only Northern Ireland). | Tom |
| Q13 | What does UK data protection law require of PrepLedger, what should its terms with restaurants say, and where does liability sit if a printed matrix is wrong? **Wording sharpened 2026-12-12 (allergen note):** "Where does liability sit between PrepLedger and the restaurant if a matrix printed from PrepLedger is wrong, and what must the terms say?" Related questions on invoice data and Erudus are Q23, Q24 and Q27. **Tom, 2026-12-12: "Yes to a solicitor before another kitchen uses a sheet with customers. I'll book that myself."** So no kitchen other than Tom's own uses a sheet with customers before the solicitor has seen it (see Q37). Tom is booking it; the question stays open until answered. | A solicitor. Nobody on the team covers this. |
| Q14 | Where do an ingredient's allergens come from: typed in from the label by the chef, or from a product database? **Narrowed 2026-12-12 (supplier note). Recommended: the chef types or confirms allergens from the label, with the date and who confirmed it; a database lookup (Erudus or a wholesaler) is a possible later prefill, always shown as "from database, not yet checked against the label". Awaiting Tom.** Found: Brakes says most other-brand allergens come from Erudus and tells customers to check the packaging; Bidfood's allergen data sits behind its own login; no published term lets PrepLedger take Erudus data at a price we know; Erudus's caterer plans (£10 to £20 a month) are for a restaurant's own use (*read*, terms partly read). The integration-partner route may be the way in; cost and conditions are unpublished (Q26, Q27). | Tom, an experiment |
| Q15 | How will restaurants pay (card, direct debit), and through which payment service? **Tom, 2026-12-12: "I'll take the first payments by hand."** So the first payments are taken by Tom by hand, with no payment service. Which payment service, and card or direct debit, stays open for roadmap stage 4 (PAY-01). Q39 (accountant: VAT and invoicing) should be answered before the first payment is taken. | Tom, `business-strategist` |
| Q16 | Is the name PrepLedger free to use? Nobody has checked. | Tom, a trade mark search |
| Q17 | How will success be tracked between now and December 2027? **Part-shaped (Tom, 2026-12-12):** the first outside kitchens are free pilots with a named date to start paying, so "did they start paying on that date" is one thing to count (assumption 3). What else is counted, and how often, is not decided. | Tom, `business-strategist` |
| Q18 | Raised 2026-12-12 (supplier note). On a line Brakes or Bidfood swapped, what does your paper delivery note show (the new product's own code and name, the old code with a changed description, or a handwritten change), and does the later invoice match it? Who sees the "alternative offered" email or screen, how does the swap reach whoever knows the recipes before the dish is cooked and sold, how do you find out today (at the door, opening the tub, the invoice), and can you switch swaps off? Real paperwork stays on Tom's device and does not come into this repository. **Still open (2026-12-12): Tom's review of the board did not answer it.** His answer that the commis marks the swap at the door says who marks it, not what the paper shows. | Tom, from his own paperwork |
| Q19 | Raised 2026-12-12 (allergen note, competitor note). How does the matrix show that an allergen is not recorded in a dish without implying "free from"? The specialist's position: never a tick or cross for absence; test a neutral empty cell with a legend in the mock-ups. FoodCore's grid uses a cross for "not present", which PrepLedger may not copy (rule 5). **Update (Tom, 2026-12-12):** the board used a neutral empty cell with a key; Tom did not object and asked for the key to be at the foot (ALG-06). The exact words of the key are not confirmed, and the question for a food-law professional on that wording stands. | `allergen-information-expert`, `ui-ux-designer`, tested with chefs; Tom to confirm |
| Q20 | Raised 2026-12-12 (allergen note). Are "may contain" statements recorded at all? Buyers at this price expect "contains" and "may contain" kept separately (competitor note, *read*). FSA best practice says a precautionary statement should only be used where an unavoidable risk has been identified (*read*). If recorded, they are kept apart from presence and name the allergen. The FSA's own page on them was not read. **Answered for roadmap stage 1 (Tom, 2026-12-12): "Yes, leave 'may contain' out of stage 1 and say so on the sheet."** In stage 1 it is not recorded, and the sheet says so (ALG-02 note). Still open: the wording of that statement on the sheet (for `allergen-information-expert`; nothing is confirmed), and whether "may contain" is recorded in a later stage. | Tom, `allergen-information-expert`, `restaurant-kitchen-expert` |
| Q21 | Raised 2026-12-12 (allergen note). Must the matrix's column names be the Annex II names, or are shorter headings acceptable? In England, does regulation 5(5) require the heading in a written non-prepacked matrix to use the name listed in Annex II of Assimilated Regulation (EU) No 1169/2011? Is a heading such as "Gluten" or "Treenuts", as in the FSA's icon matrix template, enough, or is "Cereals containing gluten" / "Nuts" required? Until answered, the proposed design uses the Annex II names. **Tom, 2026-12-12: "Yes to a solicitor before another kitchen uses a sheet with customers. I'll book that myself."** Still open until answered; the column names must be settled before another kitchen uses a sheet with customers. | A food-law solicitor or a local authority food adviser (a professional; nobody on the team) |
| Q22 | Raised 2026-12-12 (allergen note). Does the 1 March 2028 application of the UK-EU SPS agreement change, or is it meant to change, the allergen duties for non-prepacked food (Annex II, its exceptions, how the information may be given)? Does Commission Regulation (EU) 2021/382's "changes to allergen management requirements" add duties that would touch a restaurant's records or its matrix? | A food-law solicitor or local authority food adviser; also re-read the FSA and SPS pages and the consultation when it opens |
| Q23 | Raised 2026-12-12 (invoice note). Where are invoice files and any invoice reading processed? Document AI would send invoices to the EU, outside the UK; Gemini endpoints "don't guarantee data residency" and London availability is not confirmed. Is that acceptable, and what must the terms tell restaurants? Draft wording: "PrepLedger would upload photographs or PDFs of restaurants' supplier invoices to Google Cloud, possibly processed outside the UK, to extract prices. Does UK data protection law or our contracts with restaurants restrict this, and what must we tell them?" Whether the cheapest Gemini model is offered in London can be read in the Google console, or by Tom's brother-in-law. | A solicitor; Tom's brother-in-law for the London check |
| Q24 | Raised 2026-12-12 (invoice note). For how many years must or should an independent restaurant keep supplier invoices, and so how long does PrepLedger keep the files? (The note assumed "some years"; HMRC's six years for VAT records is from memory only.) Storage grows every month and is the one cost line that never falls. | An accountant |
| Q25 | Raised 2026-12-12 (invoice note). Google's spend cap covers only Gemini and Cloud Run today, not Firestore or Cloud Storage (and not Document AI), and "isn't instant" (*read*). The account needs a card, so what else protects Tom from a runaway bill: budget alerts, a per-restaurant limit in the app, the switch-billing-off message? This is for the plan, not yet a requirement. | `gcp-architect`, `devops-engineer`; Tom's brother-in-law |
| Q26 | Raised 2026-12-12 (supplier note). May we send one short, plain email to Erudus support asking about the integration-partner route (cost, conditions, whether a restaurant needs its own login, whether Brakes and Bidfood own-brand lines are included)? **Recommended: yes, it costs nothing and could change the picture. Not sent. Awaiting Tom; by default nothing is sent and the Q14 design stands.** **Deferred by Tom, 2026-12-12 ("Leave the Erudus email ... I'll look at those myself later"). Not done; nobody on the team is to do it without his say-so.** | Tom's yes |
| Q27 | Raised 2026-12-12 (supplier note). "May a UK software product, charging restaurants about £30 a month, show Erudus allergen data to its own restaurant customers, and under what licence?" The Erudus terms (*read*, last part unread) allow use for "internal business operations" and forbid "services to third parties". | A solicitor |
| Q28 | Raised 2026-12-12 (competitor note), as a candidate experiment. Question: does FoodCore show a cost for a dish when one ingredient's price is missing, and what does its matrix look like with an unknown allergen? Result that would settle it: seeing both in FoodCore's free 7-day trial (every feature, no card). Needs a sign-up in Tom's name, so **Recommended: yes, hand to the `run-experiment` skill. Awaiting Tom.** **Deferred by Tom, 2026-12-12 ("Leave ... the FoodCore trial ... I'll look at those myself later"). Not done; nobody on the team is to do it without his say-so.** | Tom's yes, then `run-experiment` |
| Q29 | Raised 2026-12-12 (competitor note). Does Kitchen CUT's supplier Gateway (suppliers send price and allergen changes for the chef to accept) reach UK independents' suppliers, and in which plan is it? If it is in a plan of £65 a month or less, the finding that the gap is real moves to "partly closed". Meez, Galley, Nory, Apicbase and Erudus's recipe builder were not read. | Research (vendor pages or a question to the vendor, which needs Tom's yes) |
| Q30 | Raised 2026-12-12 (Tom's review of the board). Tom said to ask at the door only about "things in a tub, packet, jar or tin" (ALG-04). Does that leave a gap for products that are none of those but can still carry allergens and be swapped: bread, pastry, sausages, a bottled sauce (a bottle is not on Tom's list)? Which ingredients a kitchen would want asked about, and who decides how an ingredient is recorded as packaged. **Added 2026-12-12 (roadmap consultation), the allergen specialist's position (`allergen-information-expert`):** an ingredient nobody was asked about shows as an empty cell, so the gap should be closed before any kitchen other than Tom's uses it. **Tom, 2026-12-12: "Good catch on bottles and bread, leave it as an open question."** So it stays open: ALG-04 is unchanged, no requirement is added for it, and the specialist's position is a recommendation awaiting Tom, not a decision. | `allergen-information-expert`, Tom |
| Q31 | Raised 2026-12-12 (Tom's review). When a swap is a one-off and the usual product comes back next delivery, how does the "different brand" mark end? What happens to sauce or stock already made from the old tub, which may sit in the walk-in for days? Is a dish to show both products' allergens while the old tub may still be in use (the board's guess; shown, Tom did not object, not confirmed)? Tom did not rule on any of it. | Tom, `allergen-information-expert` |
| Q32 | Raised 2026-12-12 (Tom's review). Who types in the invoices, and when: the chef, the commis, the owner, whoever does the books? Invoices often arrive days after the delivery (assumption 1). | Tom |
| Q33 | Raised 2026-12-12 (Tom's review). How many dishes does a real menu have, and how are specials handled on the matrix? The board showed eight dishes on one sheet; forty will not fit one sheet at 14 columns (ALG-07). Is a special on the matrix at all, and who enters it? | Tom |
| Q34 | Raised 2026-12-12 (Tom's review). Can a chef who is not Tom find the way through the board, and would a commis actually mark a swap, not tap through? Tom has done the job for fifteen years and knows what the product is meant to do; the board's test cannot answer this. Result that would settle it: at least one other chef, ideally also a commis, clicks through journeys 1 and 2 on a tablet without help, and what they do and where they stop is noted. Tom runs it; nothing in the repository involves real people until he does. | Tom (runs it), then `run-experiment` for the record |
| Q35 | Raised 2026-12-12 (roadmap consultation). Who reads the label when the head chef is off, or when a delivery arrives mid-service? ALG-05 and Tom's own words assume the head chef reads it before lunch service. If nobody who may enter allergens (ACC-01) is in, the dishes stay "ask the chef" (rule 4); who else may read and enter, and what the kitchen does that day, is not known. | Tom |
| Q36 | Raised 2026-12-12 (roadmap consultation). What does a kitchen do when a tub has been decanted into another container and the label thrown away? Is "label gone, not known" an answer the product offers? Proposed, for the specialist to confirm: such an ingredient counts as unconfirmed, never "none", and so rule 4 applies. Related to Q31. | Tom, `allergen-information-expert` |
| Q37 | Raised 2026-12-12 (roadmap consultation). To a solicitor: "If a free pilot sheet is wrong and a customer is harmed, where does liability sit between PrepLedger and the restaurant, and what must the pilot agreement and any insurance say?" Narrows Q13 to the pilot, before any kitchen other than Tom's uses it. **Tom, 2026-12-12: "Yes to a solicitor before another kitchen uses a sheet with customers. I'll book that myself."** Tom is booking it; still open until answered. | A solicitor. Nobody on the team covers this. |
| Q38 | Raised 2026-12-12 (roadmap consultation). To the local authority's food adviser: "Does a printed matrix that shows 'ask the chef' for unconfirmed dishes, and carries no 'may contain' information, meet regulation 5 when used with the ask-staff notice?" Related to Q20 and Q21. **Note, 2026-12-12 (Tom, 2026-12-12):** in stage 1 "may contain" is left out and the sheet says so (Q20), so the question covers a sheet with that statement. Tom's yes to a solicitor (Q13, Q37) was for the solicitor; he has not said who asks the local authority, and this stays open. | The local authority's food adviser (a professional; nobody on the team) |
| Q39 | Raised 2026-12-12 (roadmap consultation). To an accountant: "Must PrepLedger be registered for VAT before taking £30 a month from restaurants, and how should payments taken by hand be invoiced?" Bears on PAY-01 and Q15. **Note, 2026-12-12:** because Tom takes the first payments by hand (Q15), this should be answered before the first payment, not only before stage 4. Still open. | An accountant |

Provisional choices made at set-up, to be confirmed or changed by the first approved plan:

- **Cloud:** Google Cloud (Tom's choice; their brother-in-law works with it and has offered to help).
- **Stack (recommended, accepted provisionally):** a web app built with Next.js, React and TypeScript;
  running on Cloud Run; data in Firestore in London; files in Cloud Storage; sign-in with Firebase
  Authentication. The main alternative is Cloud SQL for PostgreSQL for the data.
- **Models:** every agent on the faster, cheaper model (Tom's choice, to keep costs down).
- **Team:** build team only. A legal and privacy advisor was recommended and declined for now.

## Change log

- 2026-12-06: first draft from the set-up conversation.
- 2026-12-12: updated after the first research stage (four notes dated 2026-12-12). Section 1 not changed.
  Nothing deleted; original wording kept where meaning changed.
  - Status line updated.
  - Section 5: "To be defined" notes sharpened for RCP-01, COST-01, COST-02, ALG-01 and ALG-02, marked
    Proposed. No row added, no priority changed. Note under the table on substitutions updated.
  - Section 7: added what the allergen note found (England's regulation 5 and its naming floor, the technical
    guidance now read, best-practice guidance dates, SPS in-scope list, the one published allergen change and
    1 March 2028, Owen's Law unconfirmed, Scotland's consultation, "may contain", Erudus terms, invoice data).
  - Section 9: assumption 2 reworded (original kept, struck through); notes added to 1, 3, 4 and 5.
  - Section 10: Q1, Q4, Q5, Q7, Q8, Q11, Q12, Q13 and Q14 narrowed or given a recommendation, all awaiting
    Tom; none marked answered. New questions Q18 to Q29.
- 2026-12-12 (later, Tom, 2026-12-12): Tom saw the research summary and replied. Section 1 not changed.
  Nothing deleted; Tom's words quoted where they were given.
  - Status: update paragraph added.
  - Q6 answered (GP per portion, selling price without VAT). Q2 answered in part (red below the dish's
    target, default 70%, amber within 3 points); six details listed as still open under Q2.
  - Q12 answered (England first). Section 6 region line updated; nothing added to Out of scope.
  - Q7: £3 per restaurant per month accepted as a working figure; the "£25 in total" half unconfirmed.
  - Deferred by Tom, not to be done without his say-so: Q26 (Erudus email), Q28 (FoodCore trial), the paid
    invoice-reading test under Q1. Noted also in section 9 (assumptions 1, 2 and 4).
  - Section 5: COST-02 and COST-03 given a Proposed acceptance criterion with made-up numbers. No row added,
    no priority changed.
  - Not ruled on, still "Awaiting Tom": typed prices first (Q1), prompt-and-confirm on substitutions (Q8),
    no prepacked-for-direct-sale labels (Q11), and the rest of the recommendations.
  - Plans: none approved, so none to revise. `CLAUDE.md` "Decisions so far" does not yet record Q2, Q6, Q7 or
    Q12; for the coordinator.
- 2026-12-12 (after the mock board review, Tom, 2026-12-12): Tom clicked through all four journeys and
  replied. Section 1 not changed. Nothing deleted; Tom's words quoted where given. His replies: "Yes, this is
  the product I mean"; "One round of changes is enough, then I'm happy to move on."
  - Status: second update paragraph added.
  - Section 5, rows added (priorities proposed; the roadmap decides order): ALG-03 (commis marks a swap at
    booking in; dishes unconfirmed through sub-recipes), ALG-04 (door question only for tub, packet, jar, tin),
    ALG-05 (affected dishes "ask the chef" until the label is entered), ALG-06 (key at the foot saying what an
    empty cell means), ALG-07 (14 columns visible at tablet width and on the sheet; no word broken), COST-04
    (owner's "this week" page on a phone). COST-03 reworded: amber from the target up to 3 points above, red
    below, with two added worked checks. ALG-01 and ALG-02 annotated. Notes added under the table: what Tom
    confirmed about the four journeys, and a list of what the board showed that Tom did not object to and did
    not confirm.
  - Section 6: devices line updated. Section 9: assumption 2 annotated (design confirmed, behaviour untested).
  - Section 10: Q2 (a) answered, (d) part-answered; Q3, Q4, Q9, Q19 part-answered; Q8 answered in principle as
    a design; Q18 still open. New questions Q30 to Q34.
  - Not recorded as decided (listed under the table in section 5): any screen or sheet wording, both
    products' allergens showing while the old tub may be in use, a one-tap "Nothing different today", the
    printout's date, time and "tell our staff" line, column names, "may contain", first-time set-up, yield as
    a percentage, typed prices first, who types invoices, menu size and specials, the Monday-to-Sunday week.
  - Not yet done: `allergen-information-expert` has not confirmed ALG-03 to ALG-07 in their new form;
    `restaurant-kitchen-expert` and `business-strategist` have not seen them. The board's two display faults
    (broken words, columns off the edge at tablet width) are for the designer to fix and re-check against ALG-07.
  - Plans: none approved, so none to revise. Roadmap does not exist yet.
- 2026-12-12 (roadmap consultation): the specialists found things that must exist and had no ID. Section 1
  not changed. Nothing deleted. `requirements/roadmap.md` not touched.
  - Status: update paragraph added.
  - Section 5: a second table added under COST-04 with eleven rows, each marked "Proposed 2026-12-12 from the
    roadmap consultation (who proposed it). Tom has not yet seen or agreed it", priorities proposed, each
    with an acceptance criterion on made-up data: ACC-01, ACC-02, ACC-03 (new prefix `ACC-`), ALG-08, ALG-09,
    ALG-10, RCP-02, COST-05, OPS-01 (new prefix `OPS-`), PAY-01 (new prefix `PAY-`). RCP-01 annotated: now
    split, RCP-01 for ingredients, sub-recipes and portions (stage 1), RCP-02 for quantities, units and yield
    (stage 2); the yield criterion stays open on Q5. Five overlaps listed above the table (ACC-01 with ALG-03
    and Q32; ALG-10 with rules 3 and 4; ALG-08 with ALG-01; COST-05 with COST-01).
  - Section 10: Q30 annotated with the allergen specialist's position and Tom's words ("Good catch on bottles
    and bread, leave it as an open question."); it stays open. New questions Q35 to Q39 (label reader when the
    head chef is off; decanted tub with the label gone; solicitor on pilot liability; local authority food
    adviser on regulation 5; accountant on VAT).
  - Not yet done: `allergen-information-expert` has not confirmed ALG-08 to ALG-10; `restaurant-kitchen-expert`
    has not seen ALG-10, ACC-01 or RCP-02; `business-strategist` has not seen PAY-01 or the running costs
    that ACC-, OPS-01 and ALG-09 add. No running cost figure was invented; PAY-01, OPS-01 and ALG-09 say the
    plan must find it and Tom must say yes (rule 1). The "within 5 minutes" in ACC-03 is the product manager's
    guess. Section 8 (Out of scope) not changed.
  - Plans: none approved, so none to revise. The roadmap is for the roadmap's owner to update with these IDs.
- 2026-12-12 (roadmap approved, Tom, 2026-12-12): Tom answered five questions and approved the roadmap ("With
  those recorded, I approve the roadmap."). Section 1 not changed. Nothing deleted. `requirements/roadmap.md`
  not touched here (already updated).
  - Status: update paragraph added saying the roadmap at `requirements/roadmap.md` was approved on 2026-12-12.
  - Section 3: dated note under the goal; goal unchanged. Tom: "I know the 200 goal is tight; leave it as the
    goal for now."
  - Section 8: stage boundaries added (stage 1: costing and "may contain" out; other kitchens out until the end
    of stage 2), marked as boundaries of order, not permanent exclusions.
  - Section 5: one line above the second table saying the eleven consultation requirements stay proposed and
    are confirmed or changed in each stage's plan. ALG-02 annotated: the criterion must cover the sheet saying
    "may contain" is not recorded; wording unconfirmed.
  - Section 9: assumption 3 annotated with the agreed shape of the first outside pilots (free, a named date to
    start paying about £30 a month, first payments by hand).
  - Section 10: Q20 answered for stage 1 (wording and later stages open); Q13, Q21, Q37 annotated (solicitor
    before another kitchen uses a sheet with customers, Tom booking it; all still open); Q38 annotated; Q15
    annotated (first payments by hand; payment service open for stage 4); Q39 annotated (before the first
    payment); Q17 annotated.
  - Not decided: Tom's words on the roadmap's order are recorded in the roadmap, not repeated here beyond what
    bears on a requirement or question. Plans: none approved, so none to revise.
