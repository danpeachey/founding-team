# When a supplier substitutes a product, what do the delivery note and the invoice actually show, and can a product's allergens be obtained from a database (Erudus, or the wholesaler's own data) and used inside PrepLedger without the chef typing them in from the label?

**Date:** 2026-12-12 **Status:** Done (desk research only; two things need a phone call or an email that only Tom can approve) **Feeds:** Open questions Q8 (what PrepLedger does on a substitution) and Q14 (where an ingredient's allergens come from); riskiest assumption 2 in `requirements/main_prd.md`; what the mock-ups show on the morning a different product turns up.

Labels used, as in `research/README.md`: *(read)* = the page itself was fetched on 2026-12-12 and the passage seen; *(excerpt)* = a search-result summary, not the page; *(from the founder)*; *(general knowledge)* = not checked. Two pages could not be read directly and are marked.

## In plain words

- We wanted to know whether PrepLedger can notice that Brakes or Bidfood sent a different product, and fill in the new product's allergens by itself.
- Under the rule we set beforehand, the answer is **No**. Nothing the two wholesalers publish shows a delivery note or invoice that names the swapped product by code or marks it "substitute". And no published term lets a small software product use Erudus's allergen data (Erudus is the UK food industry's shared database of product allergens) at a price we know. "Could not be found out by reading" is the honest result for several parts.
- Recommendation: design for "PrepLedger prompts the chef to check the label and confirm", and treat a database lookup as a later helper, never as the thing the matrix depends on. There is one cheap, unsent question to Erudus that could change the picture (see Decision).

## Question

When a supplier substitutes a product, what do the delivery note and the invoice actually show, and can the new product's allergens be got from a database (Erudus, Brakes or Bidfood data) and used inside PrepLedger without the chef typing them in from the label?

Decision it feeds: Q8 and Q14, and which of two mock-up screens we draw: "PrepLedger spotted the swap and shows the new product's allergens", or "PrepLedger prompts the chef to check the label and confirm".

**Rule, set before looking:**

- **Yes**: only if both (a) a Brakes or Bidfood invoice or delivery note identifies the substituted product by a product code or marks the line as a substitute, as shown in the wholesaler's own published material, and (b) per-product allergen data is available from Erudus, Brakes or Bidfood under terms that permit use inside a third-party product, at a cost a £30-a-month product could carry.
- **Partly**: one of the two holds, or it holds only for a restaurant that already has a login with the wholesaler or Erudus.
- **No**: neither can be shown from published sources. Then the design is: the chef is prompted to check and confirm.

Method chosen: desk research, public pages only, because it is the cheapest method and the rule is about what is published. Time box: one session. No sign-ups, logins, forms or messages.

## What was tried

About 17 searches and fetches on 2026-12-12. Public pages only.

Fetched and read: Erudus caterers page, Erudus integration-partners page, Erudus terms and conditions (all of it except the last ~7,000 characters), Erudus knowledge base "Integration Partners in Erudus", Erudus news article on its API; Brakes pages `brake.co.uk/help/my-brakes-online-ordering`, `brake.co.uk/why-brakes/value-range-service/reliable-service`, `brake.co.uk/allergens-nutrition` and `/allergens-nutrition/allergens`; Bidfood `bidfood.co.uk/faqs/` and `bidfood.co.uk/allergens`; the IndiCater (a third-party catering software supplier) guide to connecting to Bidfood.

Failed: `brakes.co.uk/help` (certificate error; the correct Brakes domain is `brake.co.uk`); the Crunchtime guide to integrating with Brakes (HTTP 403, so only its search-result summary is used); `erudus.com/apis` (404); the Brakes help centre `help.brake.co.uk/s/` and the Bidfood Direct online shop were not opened (a login or a script-heavy site; not attempted). Brakes' `/supplier-information-and-isupply` page returned only a footer link, so what iSupply is could not be confirmed.

## What was found

### A. What the delivery note and invoice show on a substituted line

**Observed**

1. Brakes: when an item ordered for next day is unavailable, the customer is offered alternatives, with updates in the delivery-day email. *(excerpt: search summary of Brakes pages; not read verbatim)* On the My Brakes page itself: "See your best prices and alternatives for out-of-stock items", and a 6am delivery-day email warns of items Brakes already knows are unavailable. *(read: https://brake.co.uk/help/my-brakes-online-ordering, 2026-12-12)*
2. That Brakes page "doesn't cover delivery notes". The "reliable service" page does not cover substitutes, delivery notes or invoices either. *(read: same page; https://www.brake.co.uk/why-brakes/value-range-service/reliable-service, 2026-12-12)*
3. Brakes says refunds for invoice adjustments made at the point of delivery go back to the stored card. *(read: the My Brakes page, 2026-12-12)* So an adjustment can be made at the door; what the paper then says was not published.
4. Brakes' electronic invoice file to customers' software may arrive with a delay after delivery, and changes after delivery go through customer service. *(excerpt: summary of a Crunchtime guide, which could not be opened; a third party's document, not Brakes')*
5. Bidfood: substitutions are "agreed ... on a client by client basis", and "if an item is substituted the user will be advised in the order response"; the original line is shown out of stock and the new item appears in an "order modified" notice. If no substitute is offered, the outlet must place a new order. *(read: IndiCater guide, https://indicater.atlassian.net/wiki/spaces/IUG/pages/3085435077/..., 2026-12-12; this is a third party's guide for software users, not Bidfood's own page.)* The same guide does not mention product codes or delivery notes.
6. Bidfood's FAQ says problems with an "order, delivery or invoice" go to the local depot's customer service. *(read: https://www.bidfood.co.uk/faqs/, 2026-12-12)*
7. Neither wholesaler's own published pages say whether a customer can opt out of substitutions. Not found.
8. Neither wholesaler's own published pages show what a delivery note or an invoice looks like when a line is substituted (product code, description, a "substitute" mark). Not found.

**What this means.** The substitution is announced before delivery, in an email or an online order screen, to whoever has the login. That is a different person and a different moment from the junior who signs the delivery in. Whether the paper note and the invoice carry the new code, or only a description, is not published. Test (a) of the rule is therefore not met from published sources. Not tested: any real Brakes or Bidfood delivery note or invoice. That is Tom's to say (questions below).

### B. Where a product's allergens can come from

**Erudus** (the shared database where manufacturers enter product allergens, ingredients and nutrition, and wholesalers and caterers read them)

9. Caterers can search thousands of branded products with the 14 allergens highlighted. Plans: Standard £10, Premium £17, Pro £20 a month, plus VAT where it applies. Premium adds CSV export and a recipe builder. The page shows Brakes among wholesaler logos; Bidfood is not mentioned. If a caterer gets Erudus through a wholesaler, they can download a purchase-history report with allergen data. *(read: https://erudus.com/caterers, 2026-12-12)* (In the first brief, a purchase-history download was noted already; whether Brakes or Bidfood offers it is not shown.)
10. Caterer terms: access is for the customer's "internal business operations"; the customer may not use the service "to provide services to third parties"; the data itself is not owned by the customer. *(read: https://erudus.com/terms-and-conditions, 2026-12-12; the last ~7,000 characters unread)* A separate Public API term allows storing and passing data on to the customer's own customers, with an Erudus credit and a timestamp, but forbids sub-licensing. The terms "do not specifically address third-party software providers". *(read: same page)*
11. Erudus has "integration partners" (software providers such as recipe-management and ordering tools; Kafoodle, Planglow, CaterCloud and about thirty others are listed). A partner signs an agreement and builds code against the Erudus API; users of the partner's software then see Erudus allergens, ingredients and specifications "without manual data entry". Cost, criteria and whether the caterer needs their own Erudus login are not stated. The route is to contact Erudus support. *(read: https://erudus.com/integration-partners and https://knowledgebase.erudus.com/article/1398-integration-partners-in-erudus, 2026-12-12)*
12. Erudus's Public API is described as for wholesalers, and a manufacturer API for pushing data in. *(excerpt: search summary)* The API page itself returned 404.

**Brakes**

13. Brakes says it gives "detailed, specific allergen information for every product you buy from us", on packaging and its website, and for other brands relies on manufacturers' information "via access to Erudus". It advises customers to "check the packaging on all products before you use them", and says "May contain" is given "when we have the necessary information from the supplier". The page does not mention spec sheets, downloads, feeds or substitutions, and does not say whether a login is needed. *(read: https://www.brake.co.uk/allergens-nutrition/allergens, 2026-12-12)* The My Brakes page says "View allergen information for every item across our range" as an account benefit. *(read: brake.co.uk/help/my-brakes-online-ordering, 2026-12-12)*
14. No Brakes API, data feed or third-party integration for a small restaurant was found on Brakes' own pages. *(read: pages above; absence only)*

**Bidfood**

15. Bidfood says product information is on its online ordering system (Bidfood Direct); product specifications are found by logging in; the Advice Centre (0370 3663 000, advice_centre@bidfood.co.uk) holds allergen and dietary information. *(read: https://www.bidfood.co.uk/faqs/ and https://bidfood.co.uk/allergens, 2026-12-12)*
16. Bidfood Direct has a "MyRecipes" tool: recipes built from products Bidfood supplies, with allergen icons, and the claim that "Bidfood product information is automatically updated so no need for manual uploads". A customer can replace hand-typed ingredients with Bidfood's own products. *(read: https://bidfood.co.uk/allergens, 2026-12-12)* This is a competitor-shaped feature for a Bidfood customer; it works only for what Bidfood sells and only inside Bidfood's login. The page does not mention Erudus, feeds, an API, or telling a customer when a product's allergens change.
17. A published route into Bidfood's ordering for outside software exists (IndiCater uses an electronic order and invoice link set up per customer). *(read: IndiCater guide, 2026-12-12)* Whether any such route is open to a tool like PrepLedger was not found.

**What this means.** The allergens of a product Brakes or Bidfood sells can be looked up by a customer with a login, and Brakes says most come from Erudus. But no source read shows terms that let PrepLedger take that data and show it inside its own matrix at a price we know. The Erudus caterer plans (£10 to £20 a month) are priced for a restaurant's own use; the Erudus terms say not to provide services to third parties. The integration-partner route may be the way in, but nothing published gives its cost or conditions. Test (b) is not met from published sources. Not tested: Erudus's actual coverage of Brakes' and Bidfood's own-brand products (the ones most likely to be swapped), and how fast a changed recipe reaches the database.

### C. What I think (separate from what was observed)

- Even if both tests were met, the Brakes and Bidfood material suggests the swap is told to the person who orders, before delivery, not recorded as data in a way PrepLedger can see. PrepLedger would still need someone to enter the delivery. *(my reading of items 1, 2, 5; the founder's own account of the lifecycle points the same way)*
- A database tells you what the manufacturer says about a product. It does not tell you that what is in the box is that product. Both Brakes and Bidfood themselves say to check the label. A lookup can prefill; it cannot be the confirmation. This also fits the rule that unknown or unconfirmed is never shown as "none".

### D. Kitchen practice, not verified (general knowledge, for Tom)

- A swap usually is found at the door by whoever signs the delivery in, or when a tub is opened, not from an email. *(general knowledge)*
- Small local suppliers (butcher, fishmonger, greengrocer) are not in Erudus or the wholesalers' systems at all. *(general knowledge; domain brief says the same)*

## Decision

**Under the rule: No.** (a) is not shown in either wholesaler's own published material. (b) is not shown: published terms are for a restaurant's own use, the integration-partner route has no published cost or conditions, and Bidfood's data sits behind its own login. Confidence: fairly high that nothing public settles it; low that the answer is "no" in the real world, since only Tom's paperwork and one question to Erudus could show otherwise.

**Recommendation:**

1. Draw the mock-up for Q8 as "prompt the chef to check the label and confirm". When a delivery is entered and a line's product or brand differs from the recipe's ingredient, or the chef marks "different brand today", the ingredient and every dish using it (a stock or mayonnaise sits in several) turn "unconfirmed" until the chef checks the label and confirms or edits the allergens. Nothing is guessed or defaulted to "none".
2. Q14: the chef types or confirms allergens from the label, with the date and who confirmed it. A lookup from Erudus or a wholesaler is an optional prefill later, always shown as "from database, not yet checked against the label".
3. Do not make any plan depend on a data feed from Brakes, Bidfood or Erudus until the questions below are answered.

**NEEDS YOUR DECISION (Tom):** whether we may send one short, plain email to Erudus support asking about the integration-partner route (cost, conditions, whether a restaurant needs its own login, whether Brakes and Bidfood own-brand lines are included). I did not send it: the rules say no messages to real companies without your yes. By default, nothing is sent and the design above stands.

## What it changes

- **Q8**: can be answered provisionally in `requirements/main_prd.md`: on a substitution PrepLedger flags the affected ingredient and its dishes as unconfirmed and asks the chef to check the label. `product-manager` to reword; `ui-ux-designer` to draw it for a junior signing in the delivery as well as the head chef (see questions).
- **Q14**: allergens come from the chef, confirmed against the label; database prefill is a later option and an open commercial question.
- **Riskiest assumption 2** is not met as worded ("without the chef having to notice and type it in"). Reword: "PrepLedger makes it hard for a swap to go unnoticed", not "finds it out by itself".
- **Follow-ups**: (i) Erudus partner terms (above, needs Tom's yes); (ii) the Erudus terms were only read in part and the legal effect of "internal business operations" and "services to third parties" on a product like this is a question for a solicitor (Q13): "May a UK software product, charging restaurants about £30 a month, show Erudus allergen data to its own restaurant customers, and under what licence?"; (iii) the Brakes help centre and Bidfood Direct could not be seen without logins; Tom or a customer could show what they say.

## Questions for Tom (only a chef with these accounts can say)

1. When Brakes or Bidfood swaps a line, what does the paper delivery note show: the new product's own code and name, the old code with a changed description, or a handwritten change? And does the invoice that comes later match the delivery note?
2. Who sees the "alternative offered" email or screen at your place, and how often does the swap reach the person who knows the recipes before it is cooked and sold? Can you switch swaps off on either account, and do you?
3. When a swap happens now, how do you find out: at the door, when you open the tub, or from the invoice? (A sample of which, from the paperwork, would be useful, but a real invoice stays on your own device and does not come into this repository.)

## Not covered

No real Brakes or Bidfood delivery note or invoice was seen. Brakes' and Bidfood's logged-in sites, the Brakes Help Centre, Erudus's own API page, the last part of the Erudus terms, the coverage of Erudus for own-brand lines, any price for the integration-partner route, and any pub, café or other kitchen unlike Tom's were not examined. The e-invoicing change (from 2029, *read* in the domain brief) was not revisited; the Brakes/Bidfood electronic invoice files exist today but were not read.
