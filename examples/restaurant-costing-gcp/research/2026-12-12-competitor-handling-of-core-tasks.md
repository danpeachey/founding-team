# How do FoodCore and the other tools an independent UK restaurant would compare PrepLedger to, at or near £30 a month, handle entering a recipe, keeping supplier prices up to date, a supplier substituting a product, and the allergen matrix?

**Date:** 2026-12-12 **Status:** Done (desk research; nothing was tried hands-on) **Feeds:** the mock-ups (what buyers already expect, and the one different moment); requirements RCP-01, COST-01, COST-02, ALG-01, ALG-02; open questions Q5, Q8; riskiest assumptions 2 and 3 in `requirements/main_prd.md`.

Labels: *(read)* = the vendor's own page, opened on 2026-12-12 (URL given). Pages were opened through a fetch tool that returns a summary of the page, so quotes are as that tool returned them; check a quote against the page before it goes in front of a customer. *(excerpt)* = a search-result summary, page not opened. *(general knowledge)* = not checked. *(my judgement)* = my conclusion, not a fact from a page.

## In plain words

- The gap Tom described is mostly still open. None of the products at or under about £65 a month shows, in its own public pages, both a costing that works from partly entered recipes and a way of catching what a supplier swap does to allergens. That is what the vendors' pages say; nobody has tried the products.
- The nearest miss is Kitchen CUT: it lets connected suppliers send price and allergen changes for the chef to accept, and its single-site plan costs £75 a month, above the line. FoodCore, the one at your price, tells the chef to do a manual checklist on the day a supplier changes.
- Buyers at this price already expect: sub-recipes, allergens that flow from ingredient to dish, "contains" and "may contain", price history, a spreadsheet import, a PDF of the matrix, a phone or tablet app, and a free trial of 7 to 14 days. The mock-ups should match those.
- About £30 holds up as cheap. FoodCore costing plus its matrix comes to at least £38 a month (my sum from its prices). That makes £30 for both a real price edge. It does not on its own make a reason to switch.

## Question

How do FoodCore and the other tools an independent UK restaurant would compare PrepLedger to, at or near £30 a month, handle (1) entering a recipe (yield, sub-recipes, units), (2) keeping supplier prices up to date (typed, imported, invoice scan, supplier link), (3) a supplier substituting a product, and (4) producing and printing the allergen matrix, including what happens when an ingredient's allergens are unknown?

**The decision it feeds:** what the mock-ups must match because buyers already expect it; the one moment that makes PrepLedger different; whether about £30 a month holds up; and whether the gap Tom described (one independent site, something useful before everything is entered, matrix kept right when a supplier substitutes) is real.

**The rule, set before looking (Tom approved the question 2026-12-12):**

- "The gap is real": no product at or under about £65 a month shows, in its own public material, BOTH a usable costing from partly entered data AND a way of catching a supplier substitution's effect on allergens.
- "The gap is partly closed": one product near the price shows one of the two clearly.
- "The gap is closed": a product near the price shows both. Then the idea needs a different edge.

What a marketing page claims and what the product does are different things. Nobody tried a product in this stage.

## What was tried

Desk research only, 2026-12-12. No sign-ups, trials, forms, logins or messages. Vendors' own pages first. About 30 fetches and searches were used, more than the 12 to 18 suggested, because FoodCore's help centre turned out to hold the answers and was read page by page.

Pages opened *(read)*:

- FoodCore: https://foodcore.io/pricing, https://foodcore.io, https://foodcore.io/allergen-matrix-software, https://foodcore.io/recipe-management-software, and these help pages: https://docs.foodcore.io (and its index https://docs.foodcore.io/llms.txt), /ingredients/add-ingredient.md, /ingredients/update-price.md, /recipes/create-recipe.md, /recipes/missing-data.md, /costing-and-pricing-core/how-costing-works.md, /suppliers/suppliers.md, /suppliers/price-change.md, /allergens/matrix.md, /maintenance-and-best-practices/allergen-review.md, /stock-and-inventory-growth-and-core/receipt-scan.md (all under docs.foodcore.io).
- Kitchen CUT: https://kitchencut.com, https://kitchencut.com/kc-lite, https://kitchencut.com/allergen-nutrition-labelling/, https://support.kitchencut.com/how-to-accept.
- Prepsheets: https://prepsheets.com/.
- Kafoodle: https://www.kafoodle.com/restaurant-collective-kafoodle-offer.
- MarketMan: https://www.marketman.com/pricing.
- MenuCal: https://www.foodstandards.gov.scot/business-guidance/running-a-food-business/tools-and-training/menucal and https://www.gov.uk/government/publications/menucal-calorie-and-allergen-tool.

Pages that would not load: https://www.kafoodle.com/pricing (404) and https://www.prepsheets.com/pricing (404). Prepsheets' price was read on its home page instead. Kafoodle's price comes from the one page above, and from search summaries *(excerpt)*.

Search summaries used *(excerpt)*: FoodCore on listing sites (conflicting prices); Kafoodle prices; Kitchen CUT's Gateway; Prepsheets' ingredient database; MenuCal's workflow.

Not looked at: Meez, Galley, Nory, Apicbase, Erudus's recipe builder, Growyze. Access Procure Wizard was not re-read (domain brief, 2026-12-06, stands).

## What was found

### Observed: what each product says, today

**Prices as published (ex-VAT where stated)**

| Product | Price today | Who it says it is for | Trial | Label and URL |
| :--- | :--- | :--- | :--- | :--- |
| FoodCore | Essentials £25, Growth £40, Pro £65 a month; annual = 10 months billed for 12. Prices exclude VAT. No per-user fees. Costing is on Growth or a £5 add-on; "Menus and allergen matrix" is on Pro or an £8 add-on; supplier price history is on Growth or a £3 add-on. All 14 allergens and allergen inheritance are on Essentials. The 2026-12-06 reading stands. | "kitchens of every size: bakeries, cafés, pubs, restaurants, caterers, schools". Not specifically restaurants. | 7 days, every feature, no card | *(read)* https://foodcore.io/pricing, https://foodcore.io, 2026-12-12 |
| Kitchen CUT, KC Lite | £75 a month or £750 a year (one user, 50 recipes, 50 sub-recipes, 50 menus). Multi-site: price on request. No price on the main pages. | "independent single-site hospitality businesses", "a single-site restaurant, pub, bar..." | 14 days; card not stated | *(read)* https://kitchencut.com/kc-lite, 2026-12-12 |
| Prepsheets | €44.95 a month for 100 recipes and 3 users; extra users €7.50; the allergen matrix is included in that plan; printed allergen labels are a separate module at +€22.50. | "professional kitchens"; client names suggest UK and Ireland; the page does not state a market | 14 days, no card | *(read)* https://prepsheets.com/, 2026-12-12 |
| Kafoodle | "From £60 a month", set-up costs extra, amount not stated, contract term not stated. A separate £20 a month figure was a Just Eat partner "digital menu" package *(excerpt)*, not the recipe and allergen product. | education, healthcare, hospitality, catering | Not stated | *(read)* https://www.kafoodle.com/restaurant-collective-kafoodle-offer, 2026-12-12; £20 package *(excerpt)* |
| MarketMan | $249, $299, from $449 a month. No GBP price. | Starter "for independent operators" | Not stated | *(read)* https://www.marketman.com/pricing, 2026-12-12 |
| MenuCal | Free | "food businesses" such as restaurants and cafés (FSS, Scotland) | n/a | *(read)* foodstandards.gov.scot MenuCal page, 2026-12-12 |
| Access Procure Wizard Evo | No price published | groups, regions, sites | n/a | *(read)* 2026-12-06 (domain brief), not re-read |

Corrections to the domain brief: Kafoodle is from £60, not £20 (the £20 was a different, partner package). Prepsheets €44.95 is confirmed. Kitchen CUT has a published single-site price after all: £75. FoodCore listing-site prices ("from £55", "from £19") do not match the vendor's page *(excerpt: search results, 2026-12-12)*.

**The four tasks, as each product's own material shows them**

| Product | 1. Entering a recipe | 2. Keeping supplier prices up to date | 3. A supplier substitutes a product | 4. The allergen matrix; unknown allergens |
| :--- | :--- | :--- | :--- | :--- |
| **FoodCore** (£25 / £40 / £65) | Cost per pack divided by pack size gives a cost per gram; units chosen per ingredient; sub-recipes on every plan; servings divide batch cost. "Wastage %" is added to cost, but yield (what is left after trimming) is not described. Costs "update as you add ingredients". What happens with a missing price is not stated. *(read)* docs.foodcore.io/ingredients/add-ingredient.md, /recipes/create-recipe.md, /costing-and-pricing-core/how-costing-works.md; foodcore.io/recipe-management-software; 2026-12-12 | Typed by hand (inline, form, or bulk); CSV or Excel import of ingredients; barcode import. The help page says updating a price does not recalculate recipes: you press Recompute. (The features page says recipes recalculate automatically; the two pages disagree.) No alert when a recipe's cost changes is described. Photo scan of a delivery note or receipt (Growth and up, 5 AI credits a scan) loads stock, and the page does not say it updates prices. No supplier link. *(read)* docs.foodcore.io/ingredients/update-price.md, /suppliers/price-change.md, /stock-and-inventory-growth-and-core/receipt-scan.md; foodcore.io/recipe-management-software; 2026-12-12 | No feature. Its own guidance is a manual six-step list "that day": update the supplier, check the new spec sheet, update the allergen status, recompute, check labels, reprint. Its audit looks for blank allergens, not for changes. No alert described. *(read)* docs.foodcore.io/maintenance-and-best-practices/allergen-review.md; 2026-12-12 | Grid of dishes against the 14 allergens; allergens set per ingredient and inherited by recipes; "contains" and "may contain" kept separately. A blank allergen is documented as "we don't know yet", not "none", and the recipe shows a missing-data warning. In the matrix an incomplete recipe's cell "will be flagged differently"; how it looks is not documented. Export to PDF (A4) and CSV; no date or warning on the export is described. The label designer "won't stop you printing" with missing data. The matrix is on Pro or an £8 add-on. *(read)* docs.foodcore.io/allergens/matrix.md, /ingredients/add-ingredient.md, /recipes/missing-data.md; foodcore.io/allergen-matrix-software; 2026-12-12 |
| **Kitchen CUT KC Lite** (£75) | Recipe, sub-recipe and menu costing; "instant alerts when your recipes or menus fall short of target margins". Limits of 50 recipes, 1 user. Yield, units and partly entered data: not covered. *(read)* kitchencut.com/kc-lite; 2026-12-12 | Price variances tracked. "Automated supplier price updates" and EDI listed for Multi-site only; invoice matching is a Multi-site add-on. *(read)* kitchencut.com/kc-lite; 2026-12-12 | Not covered on the KC Lite page. Elsewhere the vendor says that when chefs substitute products, change suppliers or add something, labels update automatically *(read)* kitchencut.com/allergen-nutrition-labelling/; that is the chef making the change in the system, not detecting a swap. Its supplier Gateway: connected suppliers send new price, pack size and "additional changes (e.g. allergen info)" to a list the restaurant accepts, challenges or declines line by line; accepted data applies "to recipes, menus, ordering, and stock" *(read)* support.kitchencut.com/how-to-accept; 2026-12-12. Which plan includes the Gateway is not stated. | KC Lite includes "allergen & nutrition management" for the 14 allergens and sub-allergens. Matrix by name, printing, and unknown-allergen handling: not stated. *(read)* kitchencut.com/kc-lite, kitchencut.com/allergen-nutrition-labelling/; 2026-12-12 |
| **Prepsheets** (€44.95) | Recipes by hand, bulk import, or imported for you. Says it tracks yield and wastage; sub-recipes and units not described on the page. *(read)* prepsheets.com; 2026-12-12 | The chef types the price paid *(excerpt: search summary of its help pages)*. No invoice capture or supplier link described *(read)* prepsheets.com. | Not addressed. Ingredient cost and allergen changes flow to every recipe that uses the ingredient *(read)* prepsheets.com. | Live matrix in the base plan, "contains" and "may contain", shareable by QR code or link; labels are a paid module *(read)* prepsheets.com. Each ingredient's allergens marked "Verified" with the date last checked *(excerpt)*, which I could not confirm on a page opened today. How unknown is shown: not stated. |
| **Kafoodle** (from £60) | Costing and cost targets listed; detail not found. | Not mentioned. | Not mentioned. | Shows "contains" and "may contain" per dish; no matrix named; no printing detail. *(read)* kafoodle.com/restaurant-collective-kafoodle-offer; 2026-12-12 |
| **MarketMan** ($249 and up) | Not looked at (reference only). | "AI-powered invoice scans", 50 a month on Starter, unlimited above *(read)* marketman.com/pricing; 2026-12-12 | Not looked at. | Not looked at. |
| **MenuCal** (free) | Create recipes, search each ingredient, pick its allergens; saves as you go *(excerpt: Irish MenuCal video transcript, menucal.fsai.ie; the Scottish screens may differ)*. No costing found. | None. | Business Companion says to recheck and change the file as soon as a recipe changes *(excerpt)*. No tool for it. | Manages allergen information and makes PPDS labels *(read)* FSS page. An allergen matrix is claimed by a paid partner article *(excerpt)*; not confirmed. The GOV.UK page says "free online tool", names only Northern Ireland as an area, and does not mention a matrix *(read)* 2026-12-12. |

### Observed: points worth keeping

- FoodCore's matrix does not claim "free from", but its grid uses a cross for "not present and no known cross-contamination risk", and its page says "You're never providing customers with allergen information that doesn't match what's in the product" *(read)* docs.foodcore.io/allergens/matrix.md and foodcore.io/allergen-matrix-software, 2026-12-12. That wording is outside what PrepLedger may say (set-up rule 5).
- FoodCore says "You are not legally required to display a matrix" *(read)* foodcore.io/allergen-matrix-software, 2026-12-12.
- FoodCore Essentials with the £5 costing add-on and the £8 matrix add-on is £38 a month; Growth plus the matrix add-on is £48. (Arithmetic from the prices above, ex-VAT.)
- FoodCore uses "margin" and "gross margin", not GP *(read)* docs.foodcore.io/costing-and-pricing-core/how-costing-works.md, 2026-12-12.

### Not tested

Whether anything above works as described; whether FoodCore still shows a cost when an ingredient price is missing; what the matrix looks like with an unknown allergen; how often Kitchen CUT suppliers are on the Gateway; which Kitchen CUT plan includes it; the Prepsheets and MenuCal screens; Meez, Galley, Nory, Apicbase, Erudus recipe builder.

### What I conclude *(my judgement)*

**Under the rule.**

- *Costing from partly entered data.* No product at or under about £65 states it. FoodCore says costs update as you add ingredients and flags a recipe as "missing data", but never says what it shows when a price is missing. Nobody says "useful before everything is entered".
- *Catching a substitution's allergen effect.* No product at or under £65 does. FoodCore hands the chef a checklist. Prepsheets and Kafoodle are silent. Kitchen CUT is the nearest: its Gateway can carry a supplier's allergen change to the chef for approval, but KC Lite costs £75 (above the line), its page does not list the Gateway, and it needs the supplier to be connected.
- So the result is **"the gap is real"**, with one named near-miss.

**How sure:** moderate, not high. The rule is met on what public pages say. A product can do more than its pages say, FoodCore's docs are thin on partly entered data, and two products (Kafoodle, Prepsheets) were read only briefly. A hands-on trial of FoodCore's 7 days would settle the partly-entered question for nothing, but it needs a sign-up, so Tom's yes first.

## Decision

**The answer under the rule: "the gap is real."** No product at or under about £65 a month shows both, in its own public material. Kitchen CUT's Gateway is the nearest and sits above the price line.

**Recommendations:**

1. **Match what is already expected**, or buyers will count its absence: sub-recipes; cost per gram from pack price and pack size; wastage or yield; allergens set on the ingredient and passed through to every dish; "contains" and "may contain"; a price history; a spreadsheet import; an A4 PDF of the matrix; a phone or tablet app; a 7 to 14 day free trial with no card; one price per kitchen, no per-user fees.
2. **The different moment is the delivery, not the matrix.** Everyone shows a grid. Nobody at this price asks "did anything arrive different today?" at the moment of delivery or invoice, then marks the dishes using that product as unconfirmed until the chef checks the new label. That fits the unknown-is-never-none rule and needs no supplier connection. FoodCore's unknown-allergen handling is real, so PrepLedger's edge there is stricter printing: no "complete" matrix with unconfirmed dishes, and a date on every printout. That is a judgement to test with chefs, not a researched fact.
3. **Show a GP, with the missing bits named, as soon as one ingredient is priced.** Not shown by anyone's pages; test it in the mock-up (assumption 4).
4. **£30 holds up on this evidence**, as the lowest for costing plus matrix (FoodCore £38 minimum, Prepsheets €44.95, Kafoodle from £60, Kitchen CUT £75). But FoodCore's £25 Essentials already covers all 14 allergens, inheritance and Natasha's Law labels, and MenuCal is free. So the allergen half alone is not worth £30 to a buyer who is comparing; the case is GP plus allergens in one cheap tool. Whether owners pay it is still assumption 3, untested.
5. Do not gate the matrix. FoodCore does (Pro or £8), which is an opening. Whether to use it is Tom's call.

**Rejected:**
- "The gap is partly closed", because Kitchen CUT's clear version is above the line and its plan is unconfirmed. If Kitchen CUT shows its Gateway in a £65-or-less plan, the answer moves.
- Invoice scanning as the headline: FoodCore's scan is a stock feature that does not say it updates prices; MarketMan's is $249 plus. Owners at £30 do not expect it. It would also cost per scan (ask `gcp-architect`).

## What it changes

- **Mock-ups and `ui-ux-designer`:** include the expected features above; design the delivery check ("anything different today?") and the unconfirmed state on the matrix and printout.
- **`requirements/main_prd.md`** (for `product-manager`):
  - Q5: units, yield and sub-recipes are all standard; wastage % versus a true yield needs Tom's ruling.
  - Q8: give the substitution moment a requirement if Tom agrees with recommendation 2.
  - Assumption 2 now needs a feasibility check on what it costs a supplier or a chef to flag a swap; the Gateway shows supplier connection works only where suppliers join.
  - Assumption 3: the price context is now firmer (see the table).
  - Domain brief item 5 and 6: update with the corrections above.
- **Questions this raised:**
  - Does FoodCore show a cost with a missing price? (A 7-day no-card trial would answer this; it needs Tom's yes.)
  - Does Kitchen CUT's Gateway reach UK independents' suppliers, and in which plan?
  - Is MenuCal usable in England? Not confirmed.
  - Meez, Galley, Nory, Apicbase and Erudus's recipe builder remain unread.
  - What does the FoodCore AI check do ("flag missing or implausible data")? It is mentioned and not explained.
- **Wording:** FoodCore says "margin"; PrepLedger says GP. Its "not present" cross conflicts with the claims rule; check with `allergen-information-expert` before any PrepLedger matrix uses a similar symbol.
- **Needs a professional (none here made):** nothing in this note makes a promise to customers or handles money.
