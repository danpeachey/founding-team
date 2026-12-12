# PrepLedger: roadmap

**Status:** Approved 2026-12-12 (Tom: "With those recorded, I approve the roadmap.") **Written:** 2026-12-12, from the requirements, the first research and the
product-vision mock-ups. **Kept by:** `product-manager`.

This is the order to build in, not a commitment and not a plan. Each stage starts with `/plan-feature`.

## In plain words

- **The first version is the allergen sheet and the supplier swap, in your own kitchen.** A head chef
  enters the dishes and reads each label once, prints a sheet for front of house from the first dish
  entered, and the commis marks a different brand at the door so the dishes using it say "ask the chef"
  until the label is read. It runs beside the matrix you use today until it has earned your trust.
- **Costing comes second, and that is when other kitchens join.** GP on every dish, even with a price
  missing, added to the same recipes. GP plus the sheet in one cheap tool is what the research says an
  owner would pay about £30 for, so the first paying kitchens start here, signed up by you by hand.
- **Third is the "this week" page** you said you would open: which dishes went amber or red after an
  invoice, with the reason at the top. Fourth is letting a restaurant sign up and pay without you.
- **Why this order:** the swap is what you reacted to most and what no tool near the price was found to do;
  the records behind an allergen sheet (who read which label, what each printed sheet said) cannot be added
  afterwards; and the costing questions (yield, whether invoices get typed every week) are less settled.
- **Two things to find out first:** whether a chef and a commis who are not you can follow the swap
  journey, and whether owners will commit to £30 a month. Both cost nothing and can start now, with the
  mock-ups.
- **Said plainly:** four stages before a restaurant can sign itself up is tight against 200 restaurants by
  December 2027. Nobody can give honest dates before the first plan is written. Tom: "I know the 200 goal
  is tight; leave it as the goal for now."

## Decisions for you

None outstanding. The five decisions put to Tom with the draft were all made on 2026-12-12 and are
recorded under "Decided". The next decisions are inside each stage's plan, and in "Still to find out".

Two things proposed by the specialists are in stage 1 and have been shown to Tom only in summary: a sheet
for the dishes entered so far (ALG-10), and each person signing in as themselves with their own role
(ACC-01). They are confirmed or changed in the stage 1 plan.

## The stages

| # | Stage | At the end of it… | Covers | Find out first | Size |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | The sheet and the swap, in your own kitchen | The head chef can print an allergen sheet for the dishes entered so far, and the commis can mark a different brand at the door so every dish using it says "ask the chef" until the label is read. | RCP-01 (ingredients, sub-recipes, portions), ALG-01 to ALG-10, ACC-01 to ACC-03, OPS-01 | Can another chef and a commis follow it; how wide the door question is; poor signal at the back door | Large (the largest) |
| 2 | What each dish earns | The chef can see the cost and GP per portion of every dish from typed prices, with any missing price named, and the first other kitchens start using it. | RCP-02, COST-01 (typed prices), COST-02, COST-05 | Your own worked GP example with yield; will owners commit to £30; the professional answers | Medium to large |
| 3 | Hear about a price rise this week | The owner can open "this week" on a phone and see which dishes went amber or red after an invoice, with the reason at the top. | COST-01 (the invoice routine), COST-03, COST-04 | Will invoices get typed every week, and by whom | Medium |
| 4 | Open the door | A restaurant owner can sign up, try PrepLedger and pay for it without your help. | PAY-01 | Payment service; the name; terms | Small to medium |

### Stage 1: The sheet and the swap, in your own kitchen

- **Why first:** it is the morning you described, the thing you said keeps you up at night, and the one
  thing no competitor near the price was found to do. It is also where a mistake could hurt someone, so it
  is proved in one kitchen, beside the existing matrix, before anyone else relies on it.
- **In it:** journey 4 and journey 2 of the [mock board](../design/product-vision/index.html), and the
  dish-and-ingredient part of journey 1 without prices. The engineer advises building it as two plans:
  the sheet first, then the swap.
- **Added by the specialists, not yet seen by you:** a sheet for the dishes entered so far, headed "5 of 22
  dishes" and listing the ones not yet entered, so the product gives something back before the whole menu
  is in (kitchen expert); a quick way to add tonight's special; "label gone, not known" as an answer when a
  tub has been decanted.
- **Left for later, on purpose:** all costing and GP (the chef keeps the spreadsheet until stage 2);
  "may contain" statements, which are not recorded, and the sheet says so (Tom, 2026-12-12); any feed of
  allergen data from a wholesaler or Erudus; other kitchens.
- **Has to be in from the start:**
  - Each restaurant's data kept apart from every other's, checked on the server (security, architect).
  - Each person signs in as themselves on the shared tablet, for example a name and a PIN; the commis can
    mark a swap, only the head chef can enter or clear allergens (security).
  - Every label entry, change and swap mark kept with who and when, never overwritten; an exact copy of
    every sheet printed (security, allergen specialist). None of this can be rebuilt afterwards.
  - Allergens recorded against the bought product, with the specific cereal or nut, and carried through
    sub-recipes to every dish; unknown never shown as none (allergen specialist, architect).
  - Backups that have been restored once as a test; a leaver's access cut off within minutes (security).
  - A first Google Cloud account with a card on it, a spending alert, and data in London. It needs your yes,
    with the cost stated, before it is created. The architect's estimate for this stage is under £2 a month
    (an estimate; London prices were not confirmed).
- **Before a sheet from it is used with customers** (allergen specialist's gates): no must-fix findings
  from the allergen review; the door question settled (see "Still to find out"); a paper copy in the
  kitchen; your existing matrix kept running beside it for a period you set.
- **To start it, type:** `/plan-feature the allergen sheet for my own kitchen: the head chef signs in, enters the dishes and each ingredient's allergens from the label, and prints a sheet for front of house that never looks complete while anything is unconfirmed`
  and then `/plan-feature marking a supplier swap when a delivery is booked in, so the dishes using it say "ask the chef" until the head chef reads the label`.

### Stage 2: What each dish earns

- **Why second:** GP plus the sheet is the first thing an owner would pay for (business strategist), and
  it is built on the recipes already entered: quantities, units and yield are added to the same dishes, so
  nothing is typed twice (engineer).
- **In it:** journey 1 of the mock board (cost and GP per portion on the selling price with VAT taken off,
  shown even when a price is missing) and the first typed price of journey 3.
- **Left for later, on purpose:** amber and red flags, targets and the owner's page (the owner asks the
  chef until stage 3); photographing invoices.
- **Has to be in from the start:** every price kept as a dated entry with who typed it, never overwritten,
  so "what changed this week" already has its history (engineer, architect); the commis never sees prices
  (security, who also reviews the data layout again before this stage starts).
- **When other kitchens join:** at the end of this stage, and only after Tom has seen a solicitor (he is
  booking that himself). They use it free, on the condition that the owner names a date to start paying
  about £30 a month; Tom takes the first payments by hand. An accountant should confirm the VAT position
  before the first payment (Q39).
- **To start it, type:** `/plan-feature cost and GP per portion on every dish from typed prices, with yield, and a GP shown even when a price is missing`

### Stage 3: Hear about a price rise this week

- **Why third:** it is what would make an owner keep paying each month (business strategist), and it
  depends on stage 2's prices and on invoices being typed every week, which nobody has tested.
- **In it:** journey 3 of the mock board: invoice lines listed with the last price, a doubtful price
  queried, a target GP for each dish (70% unless changed), red below target, amber up to 3 points above,
  and "this week" on the owner's phone with the reason at the top.
- **Left for later, on purpose:** a message that reaches the owner without opening the page; invoice
  photos.
- **Has to be in from the start:** a separate sign-in for the owner, on their own phone (security).
- **To start it, type:** `/plan-feature typing prices from an invoice and a "this week" page showing which dishes went amber or red, and why`

### Stage 4: Open the door

- **Why last:** the first twenty or so kitchens can come through you; the other 180 cannot.
- **In it:** signing up without you, a free trial, and paying by card or direct debit through a payment
  service. Card details never touch PrepLedger (security). None of this was on the mock board.
- **To start it, type:** `/plan-feature a restaurant signs itself up, tries PrepLedger free and pays monthly without Tom's help`

## Still to find out

| We do not know yet… | It blocks | Cheapest way to find out | Who |
| :--- | :--- | :--- | :--- |
| Can a chef and a commis who have never seen it follow the swap journey, and would the commis mark a swap or tap "nothing different"? Would a chef enter a menu for the sheet alone? (Q34, assumption 4) | Stage 1, the swap plan | Hand the mock board on a tablet to one or two chefs and a commis and watch where they stop. Costs nothing. | You run it; the team writes it up |
| How wide is the question at the door? "Tub, packet, jar or tin" misses bottles, bags, bread, pastry and sausages, and an ingredient nobody asked about shows as an empty cell. (Q30) | Stage 1, the swap plan | The allergen specialist proposes wording, you rule | You and the team |
| Who reads the label when the head chef is off, or when a delivery arrives mid-service? What ends a one-off swap, and what about sauce already made? (Q31) | Stage 1 | Your answer | You |
| Is the signal at the back door and the pass good enough, or must marking a swap work with none? (Q10) | Stage 1, before the build is designed | Your answer | You |
| How many dishes are on a menu, and how are specials handled today? (Q33) | Stage 1, the sheet layout | Your answer | You |
| Where does liability sit if a sheet is wrong, even in a free pilot; must column headings use the legal names; is "ask the chef" on a sheet an adequate way to give the information meanwhile? (Q13, Q21, and the questions in the allergen note) | Any kitchen but yours using a sheet | The written questions, sent to a solicitor or the local authority's food adviser | A professional |
| Have the allergen rules moved? The regulator's guidance says it "will change", and a consultation on food law is due. (Assumption 5, Q22) | Stage 1 plan, and again before each kitchen starts | Re-read the FSA and SPS pages | The team |
| The exact GP sum with yield, and which VAT rate applies to which dish (Q5, Q6) | Stage 2 | One dish worked by you on paper: pack price, pack size, yield, quantity, portions, selling price | You |
| Will owners commit to about £30 a month? (Assumption 3) | Stage 2's first paying kitchens, and the goal itself | Show ten owners the swap and "this week" screens with the price, with their chef there if possible, and ask for a dated yes | You |
| Will a chef, or whoever does the books, type invoice prices in every week? (Assumption 1, Q32) | Stage 3 | Time someone typing ten invoices into the mock-up; your answer on who types them | You and the team |
| Which payment service; whether the name PrepLedger is free to use; what the terms say (Q15, Q16, Q13) | Stage 4 (the name sooner: it prints on the sheet) | Business strategist compares services; a trade mark search; a solicitor | The team, you, a professional |

## Not building yet

- **Photographing or uploading an invoice.** Typing comes first; reading is behind an accuracy test you
  have put off for now.
- **Allergen data fed in from Brakes, Bidfood or Erudus.** Nothing they publish supports it; you have put
  the Erudus question off for now.
- **Labels for food packed on site before it is ordered** (prepacked for direct sale). Recommended out;
  not yet ruled.
- **Scotland, Wales and Northern Ireland.** England first.
- **More than one site, or a head office.** You ruled it out.
- **A message that tells the owner about a red dish without opening the page**, and **a reminder to the
  head chef before service.** Neither is decided; both would add a running cost.
- **A prompt to re-read a label when a supplier changes a recipe under the same name.** Suggested in the
  mock-up review; needs a requirement first.
- **Spreadsheet import, price charts, a PDF of the sheet.** Buyers at this price expect them; no
  requirement yet.
- **Customers reading the matrix on a screen.** Not decided (Q4).

## What this rests on

- The mock board, [`design/product-vision/index.html`](../design/product-vision/index.html), and its
  write-up, [`experiments/product-vision/README.md`](../experiments/product-vision/README.md): you clicked
  through all four journeys and said "Yes, this is the product I mean."
- The research notes of 2026-12-12 in [`research/`](../research/README.md), and sections 5, 9 and 10 of
  [`main_prd.md`](main_prd.md).
- **Stage 1 rests on something checked:** your own reaction to journeys 2 and 4, a competitor review from
  vendors' own pages (none was tried), and the allergen rules read on the regulator's pages and checked a
  second time. It also rests on a guess: that someone other than you will do it.
- **Stage 2 rests on your word** for the GP sum and on the research that £30 undercuts the nearest
  competitor's costing-plus-matrix price (£38). Whether owners will pay is a guess.
- **Stage 3 rests on a guess:** that invoice prices get typed every week.
- **Stage 4 rests on nothing checked yet.**
- The sizes are the engineer's judgement, next to each other. The running-cost figures are estimates.

## Where the specialists disagreed

- **Costing in stage 1 or stage 2.** *Business strategist:* put a thin costing (typed prices, GP per
  portion, no yield) into stage 1, because the owner pays for GP and a stage without it cannot test the
  price. The kitchen expert leans the same way: a head chef wants the sheet first, but the owner wants GP.
  *Engineer:* stage 1 is already the biggest and should be split, not added to. *Product manager and
  allergen specialist:* allergens first; the risk is in the step from built to used. **Recommendation:**
  keep costing out of stage 1, run stage 1 only in your own kitchen, and let other kitchens join at the
  end of stage 2, when GP and the sheet are both there. The price test does not wait: it can be run now
  with the mock-ups. **Tom decided** (2026-12-12): "Yes, costing second. I'd have guessed costing first, but
  the point about the records not being addable later settles it for me."
- **The question at the door.** *You:* "Ask only about things in a tub, packet, jar or tin. Nobody will go
  through thirty lines at the door." *Allergen specialist:* that is the worst gap, because bottled sauces,
  bread, pastry and sausages are never asked about; ask about every bought-in ingredient, or close the gap
  before any pilot. **Recommendation:** keep your short question and widen its words to anything that
  comes with a label, with bread, pastry and sausages named. **Your decision:** "leave it as an open
  question" (2026-12-12). It is settled in the swap plan.
- **How much stage 1 must give back before the whole menu is entered.** *Kitchen expert:* as proposed it
  repeats the fault you described in other tools; print a sheet for the dishes entered so far. *Nobody
  disagreed.* It is in stage 1 as ALG-10, awaiting your yes.

## Decided

- 2026-12-12: "GP is per portion on the selling price with VAT taken off."
- 2026-12-12: "Wrecked means it drops below the target for that dish; 70% as the default is fine", with
  "amber up to 3 points above target, red below it."
- 2026-12-12: "England first."
- 2026-12-12: "The owner would open a 'this week' page on a phone."
- 2026-12-12: "Yes, this is the product I mean. Journey 2 is the one."
- 2026-12-12: "The commis marks it and I read the label before lunch service… If I haven't, those dishes
  are 'ask the chef' and front of house comes to the pass."
- 2026-12-12: "Ask only about things in a tub, packet, jar or tin." Bottles and bread: "leave it as an
  open question."
- 2026-12-12: the Erudus email, the FoodCore trial and the invoice-reading test are left for now; Tom will
  look at them himself.
- 2026-12-12: £3 per restaurant per month is "fine as a working figure" for the running cost.
- 2026-12-12: the order of the stages: "Yes, costing second. I'd have guessed costing first, but the point
  about the records not being addable later settles it for me."
- 2026-12-12: where stage 1 runs: "Yes, my own kitchen first, beside the matrix I already keep."
- 2026-12-12: professional advice: "Yes to a solicitor before another kitchen uses a sheet with customers.
  I'll book that myself."
- 2026-12-12: the first outside kitchens: "Yes, first outside kitchens free with a named date to start
  paying, and I'll take the first payments by hand."
- 2026-12-12: "Yes, leave 'may contain' out of stage 1 and say so on the sheet."
- 2026-12-12: the goal: "I know the 200 goal is tight; leave it as the goal for now."
- 2026-12-12: "With those recorded, I approve the roadmap."

## Change log

- 2026-12-12: first draft.
- 2026-12-12: Tom's five decisions recorded; status set to Approved.
