# What does it cost to read invoices with Google's Invoice Parser or a Gemini model, and what would PrepLedger's whole Google Cloud bill be at 10 and at 200 restaurants?

**Date:** 2026-12-12 **Status:** Done (desk research only; accuracy not tested, several London prices not confirmed) **Feeds:** open questions Q1 (how prices get in) and Q7 (acceptable running cost); COST-01; whether "photograph the invoice" belongs in the mock-ups and an early stage of the roadmap; the later architecture plan.

Labels used throughout: *(read)* means the page itself was fetched on 2026-12-12 and the passage seen. *(excerpt)* means a search-result summary of a Google page or a third-party page, not seen on Google's own page by us. *(general knowledge)* means from memory, not checked today and possibly out of date. *(assumption)* means a number we chose, for Tom to correct.

## In plain words

- **Document AI, Google's ready-made invoice reader, is too dear for this product.** It is listed at about 10 cents (about 8p) per invoice, which is £3 to £8 per restaurant per month on its own, against the £3 limit we set. It cannot be run in London (the nearest place is "the EU"), and Google's "stop spending" switch does not cover it. Its documented fields do include description, quantity, unit price and product code for each line.
- **Reading invoices with a Gemini model (Google's general-purpose AI) is cheap enough:** roughly a fifth of a penny to one penny per invoice, so at most about £1 per restaurant per month. Whether it reads real UK supplier invoices accurately is not something reading can settle.
- **Without invoice reading, the whole Google bill is about £0 to £1 a month with 10 restaurants and roughly £3 to £41 with 200.** With Gemini reading added it is about £0.50 to £10 with 10 restaurants and £13 to £226 with 200. Even the top figure is under 4% of the £6,000 a month that 200 restaurants would pay.
- **Recommendation:** build typing-in first; show "photograph the invoice" in the mock-ups as a clearly later option; do not choose Document AI; run one small, cheap test of Gemini on made-up invoices (needs Tom's yes) before putting it in a plan.

## Question

What does Google's Document AI Invoice Parser cost and what does it say it extracts; what would reading invoices with a Gemini model cost instead; and what would PrepLedger's whole monthly Google Cloud bill be, at London prices, with 10 restaurants and with 200?

**Decision it feeds:** Q1 and Q7, and whether "photograph the invoice" belongs in the mock-ups and an early roadmap stage.

**The rule, set before looking.** Tom has not set a running-cost figure. The working test below is the coordinator's assumption, for Tom to confirm (it is not Tom's rule): the whole Google Cloud cost stays under 10% of the price, that is under £3 per restaurant per month at 200 restaurants (£600 a month in total), and under about £25 a month in total while there are 10 or fewer restaurants.
- *Yes, invoice reading belongs in the picture:* at published list prices, reading at the volumes below keeps the total inside that test, AND the service's own documentation says it returns line items with description, quantity, unit price and product code.
- *No, typed first:* it breaks the test, or the documented fields do not cover line items.
- How accurately it reads a UK foodservice invoice cannot be settled by reading. It is left to an experiment (described under "What was found").

## What was tried

Desk research on Google's public pages, 2026-12-12. No cloud resource was created, no command was run against any account, nothing was signed up for. The fetch tool could not render several Google price tables (they load by script and came back as a title only), so for those the figure comes from a search-result summary of Google's page and is marked *(excerpt)*.

Read in full or in part *(read)*:
- Invoice Parser documentation: https://docs.cloud.google.com/document-ai/docs/invoice-parser and the processor list https://docs.cloud.google.com/document-ai/docs/processors-list
- Document AI locations: https://docs.cloud.google.com/document-ai/docs/regions
- Gemini pricing page (titled "Gemini platform pricing"; the first 100,000 of about 175,000 characters were read): https://cloud.google.com/vertex-ai/generative-ai/pricing
- Gemini locations: https://docs.cloud.google.com/vertex-ai/generative-ai/docs/learn/locations
- Gemini page counting (this is the Gemini developer documentation, not the Google Cloud page): https://aistudio.google.com/docs/document-processing
- Firebase pricing summary: https://firebase.google.com/pricing and Firestore billing example: https://firebase.google.com/docs/firestore/billing-example
- Cloud Billing budgets: https://docs.cloud.google.com/billing/docs/how-to/budgets and spend caps: https://docs.cloud.google.com/billing/docs/how-to/budgets-spend-caps

Search-result summaries only *(excerpt)*: Document AI price (https://cloud.google.com/document-ai/pricing); Cloud Run Tier 2 rates (https://cloud.google.com/run/pricing); Firestore, Cloud Storage and Cloud SQL London prices (https://cloud.google.com/firestore/pricing, https://cloud.google.com/storage/pricing, https://cloud.google.com/sql/pricing, plus two third-party price sites, bytebase.com and sparecores.com); Secret Manager and Cloud Logging prices (https://cloud.google.com/secret-manager/pricing, https://cloud.google.com/products/observability/pricing); the exchange rate (poundsterlinglive.com).

**Exchange rate (assumption, with source).** Prices are published in US dollars. We use £1 = $1.30, so $1 = £0.77. A search result from Pound Sterling Live showed 1.2987 and an early-December 2026 average of 1.3008 *(excerpt, no timestamp, so not a confirmed rate for today)*. A 3% move in the rate changes no conclusion.

**Assumptions for Tom to correct** (the coordinator's, from the brief):
- Invoices per restaurant: low 40 a month, high 100 (3 to 6 suppliers, 2 to 5 deliveries a week each), 1 to 2 pages each, about 15 to 40 lines.
- Users: 1 to 3 per restaurant. Sessions: low 2 a day, high 3 users x 3 a day; 30 days a month.
- Each session makes about 30 (low) to 60 (high) requests to the server; each request uses about 0.3 vCPU-second (no sharing between requests, which overstates) and 0.5 GiB. Each session reads about 400 (low) to 600 (high) data documents. These are *(assumption)*; the real figures need a measurement once there is a working app.
- Each page sent to the tablet averages about 20 KB (the app's code is cached by the tablet after the first visit) *(assumption)*.
- Invoice files: average 0.3 MB (low, mostly PDFs) to 1 MB (high, many photos). The bill is worked out for the end of the first year with all 200 restaurants having been there all twelve months (an overstatement, since customers arrive gradually). **Assumption on keeping files: some years.** HMRC's rule for keeping VAT records is, to our recollection, six years *(general knowledge, not checked)*; how long PrepLedger must or should keep invoices is a question for an accountant. Six years of the high case would be about 1.4 TB, roughly six times the first-year storage figure, about £28 a month at the rate used (this is the figure to watch, and a lifecycle rule or shrinking photos on upload would cut it).

## What was found

### Observed: Document AI Invoice Parser

- **Price: $0.10 for one "count", where a count covers up to 10 pages of one document** (a 1-to-10-page document costs $0.10; 11 to 20 pages costs $0.20) *(excerpt: search-result summary of https://cloud.google.com/document-ai/pricing; the page itself would not load by script, so this was not seen on Google's page)*. A 1-to-2-page invoice is therefore $0.10, about 7.7p. The same summary mentions discounted rates of $0.09 and $0.08 under one- and three-year Gemini Enterprise savings plans *(excerpt)*, which a tiny customer would not use. It also mentioned one cached copy of the page showing "$0.05 per classified document" for this processor, which it judged to be a table error *(excerpt)*. A free allowance for this processor was not found.
- **Fields it documents** *(read: https://docs.cloud.google.com/document-ai/docs/invoice-parser, 2026-12-12)*: line items `description`, `quantity`, `unit`, `unit_price`, `amount`, `product_code`, `purchase_order`; supplier name, address, tax ID, email, phone, IBAN; invoice ID and date, due date, total, net and tax amounts, currency, payment terms; VAT `tax_rate`, `tax_amount`, `amount`, `category_code`. English is a listed language. So the "documented fields" half of the rule is met. The documentation does not mention a pack size field ("6 x 1 kg") apart from the free-text description, and does not list file types for this processor (JPEG and PNG were not mentioned on the page), which matters for tablet photos.
- **Limits** *(read)*: 15 pages per online request (30 with a special option), 200 per batch.
- **Where it runs** *(read: same page and processor list)*: `asia-south1`, `asia-southeast1`, `australia-southeast1`, `eu`, `northamerica-northeast1`, `us`. **There is no London or UK location for the Invoice Parser.** The regions page says Document AI has "limited support" for single regions including London, but does not list the Invoice Parser there *(read: https://docs.cloud.google.com/document-ai/docs/regions)*. Using it would send supplier invoices to the EU multi-region, outside the UK.

### Observed: Gemini

- **Product name.** The Vertex AI name has changed: Google's spend-cap page says "Gemini Enterprise Agent Platform (formerly Vertex AI)" *(read)*, and the price page for Gemini models is titled "Gemini platform pricing" *(read)*. Name to use in plans: Gemini Enterprise Agent Platform (formerly Vertex AI).
- **Cheapest current model that accepts images or PDFs, on the page today:** Gemini 3.1 Flash-Lite, per million tokens (a token is a small chunk of text or image, the unit AI models are billed in): $0.25 input (text, image, video) and $1.50 output, on the "global" endpoint; $0.275 and $1.65 on non-global (regional) endpoints *(read: https://cloud.google.com/vertex-ai/generative-ai/pricing)*. Output is billed as "text output (response and reasoning)", so any "thinking" the model does is billed as output. Gemini 3.5 Flash-Lite is $0.30 and $2.50 *(read)*. A half-price Flex/Batch tier exists ($0.125 and $0.75 for 3.1 Flash-Lite, global) *(read)*, usable if a chef can wait for the result. An older Gemini 2.0 Flash Lite at $0.075 and $0.30 sits in a legacy section *(read)*; we do not rely on it.
- **How a page is counted.** Google Cloud's page, for the older 2.0 models, says a 1024x1024 image uses 1,290 tokens and "PDFs are billed as image input, with one PDF page equivalent to one image" *(read)*. It gives no figure for the 3.x models. The Gemini developer documentation says, for Gemini 3 models, about 280, 560 (default) or 1,120 tokens per page depending on a resolution setting, and that embedded text in a PDF is extracted at no extra token charge *(read: aistudio.google.com/docs/document-processing, which is a different Google site and may not match Google Cloud billing)*.
- **Region.** The locations page lists London (europe-west2) and an EU multi-region as columns, with the 3.1 and 3.5 Flash-Lite models in the rows, but the tick marks did not survive, so **whether these models are offered in London is not confirmed** *(read, inconclusive)*. The same page says "Endpoints don't guarantee data residency or in-region ML processing" and that a separate data-residency page applies *(read; that page was not read)*.
- **Per-invoice cost (worked out from the above; US dollars as published, then pounds at $1 = £0.77):**

| Case | Input tokens | Output tokens | Rates used | Cost per invoice |
| :--- | :--- | :--- | :--- | :--- |
| Low: 1 page, 15 lines | about 1,000 (one page about 600, plus about 400 for the instructions) | about 800 | 3.1 Flash-Lite, non-global ($0.275 / $1.65) | $0.0016, about £0.0012 |
| Middle: 1.5 pages, 25 lines | about 2,000 | about 1,500 | same | $0.0030, about £0.0023 |
| High: 2 pages, 40 lines, "thinking" tokens included, dearer model | about 3,100 (2 pages at 1,290 plus 500) | about 4,000 | 3.5 Flash-Lite, global rates plus 10% *(assumption: the regional price for 3.5 was not read)* ($0.33 / $2.75) | $0.012, about £0.0092 |

  Arithmetic, low case: 1,000 x $0.275 / 1,000,000 = $0.000275; 800 x $1.65 / 1,000,000 = $0.00132; total $0.0016. High case: 3,100 x $0.33 / 1,000,000 = $0.0010; 4,000 x $2.75 / 1,000,000 = $0.011; total $0.012. The token counts are estimates *(assumption)*; the real ones come from a test. Output is the larger part of the cost in every case.
- **Document AI is therefore about 8 to 60 times dearer per invoice** ($0.10 against $0.012 to $0.0016).

### Observed: stopping a runaway bill

- A budget with alerts only "doesn't automatically cap Google Cloud ... usage or spending" *(read: https://docs.cloud.google.com/billing/docs/how-to/budgets)*.
- A **spend cap** budget can pause usage, but only for four services today: Gemini API, Gemini Enterprise Agent Platform (formerly Vertex AI), Cloud Run, and Cloud Run functions; "additional services will be included in subsequent releases". It applies to one project and one service at a time, is monthly, works on estimated list-price cost, "isn't instant and any cost overages are billed as normal", does not pause persistent resources such as storage, and must be lifted by hand *(read: https://docs.cloud.google.com/billing/docs/how-to/budgets-spend-caps)*. The page does not say whether the feature is in preview or general release.
- A budget alert can also trigger a message that switches Cloud Billing off for a project, described on the budgets page but with the steps not read *(read, partly)*.
- **What follows (conclusion):** the two things that can run away with money, Gemini reading and Cloud Run, can be capped by Google. **Document AI, Firestore, Cloud Storage and sign-in cannot be capped this way**, so a Document AI loop would be billed until someone noticed. For Gemini, use both the Google spend cap and a PrepLedger limit per restaurant (for example 150 invoice reads a month, then typed entry only).
- Firebase's Blaze plan (pay as you go, a card on file) is required for App Hosting and Cloud Run; the free Spark plan does not offer them *(read: https://firebase.google.com/pricing)*. So the account is never "free only"; the free allowances just mean a small bill.

### Observed: other services (prices as found)

| Service | What we found | How known |
| :--- | :--- | :--- |
| Cloud Run, request-based, no minimum instances | $0.000024 per vCPU-second, $0.0000025 per GiB-second, $0.40 per million requests (listed as the Tier 2 default column; London is Tier 2). Free tier: 180,000 vCPU-seconds, 360,000 GiB-seconds and 2 million requests a month, applied as a spending discount at Tier 1 prices. Idle instances that are not minimum instances are not charged. | *(excerpt)* for the rates; free tier and London = Tier 2 *(read 2026-12-06 by the set-up session, confirmed by the same search summary today)*. Our memory is that Tier 2 rates are about 40% above Tier 1 *(general knowledge)*; if so the Cloud Run row below rises by about £6 at the high end. |
| Firestore Standard | Free quota per day: 50,000 reads, 20,000 writes, 20,000 deletes, 1 GiB stored, 10 GiB a month outbound *(read: Firebase pricing)*. Paid rates **for London not found**. The Firebase example uses the North America multi-region (nam5): $0.06 per 100,000 reads, $0.18 per 100,000 writes, $0.18 per GB stored *(read: billing example)*. A summary also showed $0.03 and $0.09 for a default region *(excerpt)*. | We use the dearer nam5 rates. London may be higher still *(general knowledge)*. |
| Cloud Storage, London | About $0.0274 per GiB-hour listed on the page, which is roughly $0.02 per GiB a month, region not stated; Class A operations (uploads) $0.005 or $0.01 per 1,000; Class B (downloads) $0.0004 per 1,000 *(excerpt)*. **London Standard rate not confirmed.** The Firebase free storage quota applies only to buckets in three US regions, so a London bucket is paid *(read)*. | We use $0.025 per GB a month, rounded up. |
| Sign-in (Firebase Authentication on Identity Platform) | No cost up to 50,000 monthly active users on email and social sign-in; phone sign-in is billed per text *(read: Firebase pricing)*. | 600 users at 200 restaurants is nowhere near it. Do not use text-message sign-in. |
| Secret Manager | 6 active secret versions free; $0.06 each a month beyond that; 10,000 accesses free *(excerpt)*. | Gemini and Document AI use the app's own Google identity, so few secrets are needed. |
| Cloud Logging | First 50 GiB per project a month free; then $0.50 per GiB *(excerpt)*. | Three million requests of about 1 KB each is about 3 GB. |
| Firebase App Hosting | Needs Blaze. Outbound data: 10 GiB a month free, then $0.20 per GiB uncached ($0.15 cached); 5 GB storage free then $0.10 per GB. Cloud Run, Cloud Build, Artifact Registry, Logging, Secret Manager "billed at Google Cloud rates" *(read: Firebase pricing)*. | No separate fee for the hosting itself; its cost is the Cloud Run it sits on. We use its outbound rate as the stand-in for network cost since Cloud Run's own egress price was not read. |
| Cloud Build and Artifact Registry (building and storing the app) | Not read. We assume £0 to £1 a month. | *(general knowledge, not checked)* |
| Cloud Scheduler, Cloud Tasks (only if reading is done in the background) | Not read. We assume £0 at this size. | *(general knowledge, not checked)* |
| **Cloud SQL for PostgreSQL, smallest (shared-core db-f1-micro), London, as the data alternative** | Google's page would not load. Third-party price sites disagree: about $0.0216 an hour (about $16 a month) against about $9 a month. Google says shared-core is charged for every second it runs, so it never goes to zero *(read 2026-12-06)*. Storage and backups extra. | *(excerpt, third-party; not confirmed on Google's page)*. Assume about £12 to £24 a month as a floor, at any number of restaurants. |

### The cost table

All in pounds a month at $1 = £0.77. "Low" and "high" use the low and high assumptions above for that number of restaurants. Rows are for the typed-first design (Cloud Run, Firestore, Cloud Storage London, Firebase sign-in).

| Service | 10 restaurants, low | 10, high | 200, low | 200, high |
| :--- | ---: | ---: | ---: | ---: |
| Cloud Run (the app's server) | 0 | 0 | 0 | 15.3 |
| Firestore (the data) | 0 | 0 | 1.9 | 11.4 |
| Cloud Storage London (invoice files, end of year one) | 0 | 0.2 | 0.6 | 4.7 |
| Data sent out (network) | 0 | 0 | 0 | 8.5 |
| Sign-in | 0 | 0 | 0 | 0 |
| Secret Manager | 0 | 0 | 0.3 | 0.3 |
| Logging | 0 | 0 | 0 | 0 |
| Building and storing the app (assumed) | 0 | 0 | 0.5 | 1.0 |
| **Total, typed first, no invoice reading** | **0** | **0.2** | **3.3** | **41.2** |
| Add: reading with Gemini (range, see arithmetic) | 0.5 | 9.2 | 9.9 | 184.8 |
| **Total with Gemini reading** | **0.5** | **9.4** | **13.2** | **226.0** |
| Add instead: reading with Document AI | 30.8 | 77.0 | 616.0 | 1,540.0 |
| **Total with Document AI reading** | **30.8** | **77.2** | **619.3** | **1,581.2** |
| Per restaurant at 200, typed first / Gemini / Document AI | | | £0.02 / £0.07 / £3.10 | £0.21 / £1.13 / £7.91 |
| Share of the £30 price at 200 | | | 0.1% / 0.2% / 10.3% | 0.7% / 3.8% / 26% |
| Income at £30 (for scale) | £300 | £300 | £6,000 | £6,000 |

**Arithmetic, so it can be checked** (dollars first, then x 0.77; the 30-day month; free allowances taken off first):
- *Invoices read:* 10 restaurants: 400 (low) or 1,000 (high) a month. 200 restaurants: 8,000 or 20,000.
- *Cloud Run, 200 high:* requests = 200 restaurants x 3 users x 3 sessions x 30 days x 60 requests = 3,240,000. vCPU-seconds = 3,240,000 x 0.3 = 972,000; less 180,000 free = 792,000 x $0.000024 = $19.01. GiB-seconds = 3,240,000 x 0.5 x 0.3 = 486,000; less 360,000 free = 126,000 x $0.0000025 = $0.32. Requests: 3,240,000 less 2,000,000 free = 1,240,000 x $0.40 per million = $0.50. Total $19.83 = £15.3. (The free amounts are really worth Tier 1 prices; ignored.) 200 low: 200 x 1 x 2 x 30 x 30 = 360,000 requests; 108,000 vCPU-seconds, under the 180,000 free, so £0. 10 restaurants: far under the free tier, £0.
- *Firestore, 200 high:* sessions = 200 restaurants x 3 users x 3 sessions x 30 days = 54,000; at an average of about 330 document reads a session (the app keeps what it has already read, so a session reads only what it shows) = about 18 million reads a month. This read count is a rough *(assumption)* and **the largest uncertainty after invoice reading**; it needs measuring. 18,000,000 less 1,500,000 free (50,000 x 30) = 16,500,000 x $0.60 per million = $9.90. Writes: high 7,000 per restaurant (100 invoices x 30 lines x 2 documents, plus 1,000 edits) x 200 = 1,400,000, less 600,000 free = 800,000 x $1.80 per million = $1.44. Storage: 200 x about 100 MB = 20 GB, less 1 free = 19 x $0.18 = $3.42. Total $14.76 = £11.4. 200 low: reads 200 x 1 x 2 x 30 x 400 = 4,800,000 less 1,500,000 free = 3,300,000 x $0.60 = $1.98; writes under the free amount; storage 4 GB less 1 = 3 x $0.18 = $0.54; total $2.52 = £1.9. 10 restaurants: under the free daily quota, £0 (high: about 900,000 reads a month is 30,000 a day against 50,000 free).
- *Cloud Storage:* high 200: 200 x 100 MB a month x 12 months = 240 GB x $0.025 = $6.00, plus uploads (20,000 a month x $0.005 per 1,000 = $0.10) = $6.10 = £4.7. Low 200: 200 x 12 MB x 12 = 28.8 GB x $0.025 = $0.72 = £0.55, shown as £0.6. 10 high: 12 GB = $0.30 = £0.2. 10 low: 1.4 GB = £0.03, shown as 0.
- *Network, 200 high:* 3,240,000 requests x 20 KB = about 65 GB; less 10 free = 55 x $0.20 = $11.00 = £8.5. 200 low: 7 GB, under the free amount.
- *Gemini:* 10 low 400 x $0.0016 = $0.64 = £0.49; 10 high 1,000 x $0.012 = $12.00 = £9.2; 200 low 8,000 x $0.0016 = $12.80 = £9.9; 200 high 20,000 x $0.012 = $240.00 = £184.8. Mixing the lowest volume with the lowest per-invoice cost and the highest with the highest makes this a range, not a forecast. At the middle per-invoice cost ($0.0030) and 60 invoices a restaurant, 200 restaurants would be 12,000 x $0.0030 = $36 = £28.
- *Document AI:* 400 x $0.10 = $40 = £30.8; 1,000 x $0.10 = $100 = £77.0; 8,000 x $0.10 = $800 = £616.0; 20,000 x $0.10 = $2,000 = £1,540.0.

(The number of document reads per session is a guess. A design that reads whole collections on every screen would cost several times more than the Firestore line; one that reads only what it shows would cost much less. Measure it first in a spike.)

**The biggest cost:** with typed entry only, it is Cloud Run's server time (£15 at 200 restaurants, high), then Firestore reads and the outbound data. **With invoice reading, reading itself is the biggest cost by far:** £185 for Gemini or £1,540 for Document AI at 200 restaurants, high. After that, invoice file storage grows every month and is the one line that never falls.

**Cloud SQL beside this (not in the table).** A shared-core Cloud SQL instance would add a fixed £12 to £24 a month from the first day, and replace Firestore's £0 to £11. At 10 restaurants that is roughly half to all of the £25 limit before any other cost. Whether Cloud SQL's smallest instance would cope with 200 restaurants was not checked.

### What was not tested or not confirmed

- **How accurately either service reads a UK foodservice invoice.** Nothing was run. Pack sizes ("6x1kg", "case of 12"), the line with a price per case against a quantity in kilos, credit notes, a photo taken at an angle in a kitchen, and a handwritten correction are exactly where invoice readers are weakest *(general knowledge)*.
- The Document AI price itself was not seen on Google's own page, only in a summary of it; no free allowance was found; the "$0.05 per classified document" oddity is unexplained.
- London prices for Firestore, Cloud Storage and Cloud SQL, and Cloud Run's own egress price; whether Gemini 3.1 Flash-Lite is offered in London; the Gemini 3 per-page token count on Google Cloud (only the older 2.0 figure and another Google site's figure); the second half of the Gemini price page (about 75,000 characters, not read); whether spend caps are in preview or general release.
- Whether Gemini can be told to return exactly the fields we want (description, quantity, pack size, unit price, product code). We expect it can (general knowledge, "structured output"), but did not read that page; this is why the "documented fields" half of the rule does not transfer to Gemini and is not claimed.
- Real traffic: the request and read counts are our assumptions.

### The smallest experiment that would settle accuracy

Make 15 invoices that look like a UK cash-and-carry or produce supplier's, with invented firms and prices (no real restaurant's invoices; a real invoice would stay on Tom's device and Tom would report the result): some clean PDFs, some phone photos at an angle, one credit note, one with a pack-size line, one with a handwritten change. Write down the right answer for every line by hand. Run them through Gemini 3.1 Flash-Lite and through the Document AI Invoice Parser in the EU location, and count the lines where description, quantity, pack size, unit price and line total are all right, and whether each wrong line could have been caught automatically (quantity x unit price should equal the line total). Suggested pass mark, set now: at least 95% of lines fully right, and every wrong line caught by that check or flagged for the chef to look at. **It would cost about $1.50 for Document AI (15 invoices x $0.10) and under 10 cents for Gemini, but it uses a paid Google Cloud account (a card on file), so it needs Tom's yes first, with the cost stated.** It should also be shown to Tom's brother-in-law, who has offered to help with Google Cloud.

## Decision

**Under the rule, as set:**
- **Document AI Invoice Parser: no.** Its documented fields do cover line items with description, quantity, unit price and product code, but at about 10 cents an invoice it costs £3.10 to £7.90 per restaurant per month at 200 restaurants, against a £3 limit (and about £31 to £77 against £25 total at 10 restaurants). It also cannot run in London and cannot be capped by Google's spend cap.
- **Gemini reading: yes on cost, not yet decided on accuracy.** The total stays inside the test at both sizes (£0.50 to £9.40 at 10 restaurants; £13 to £226 at 200, which is up to £1.13 a restaurant). The rule's second clause (documented line-item fields) is met by Document AI only; for Gemini the fields are whatever we ask for, and whether it asks reliably and reads real invoices accurately is unknown.

**How sure:** the cost conclusion for Document AI is firm in direction (even a 50% error in the price leaves it far above the limit) but rests on an *(excerpt)* price. The Gemini cost is a range that the token counts could move by two or three times either way, still inside the limit. The totals of the typed-first design are rough; the largest swing is how many documents the app reads.

**Recommendation for Tom:**
1. Treat typing in prices (with a quick way to confirm a changed price) as the first version of COST-01 (Q1). It costs nothing to run and does not depend on an untested reader.
2. Put "photograph the invoice and check what it read" in the mock-ups as a later option, shown clearly as a second stage, so chefs can react to it. Put it in the roadmap after the typed version, behind the experiment above.
3. Do not choose Document AI. If invoice reading goes ahead, use a Gemini model, with a per-restaurant monthly limit and a Google spend cap on the project, and let the chef confirm every price before it changes a costing (which is also a safety check on accuracy).
4. Ask Tom to confirm or replace the working test (Q7): under £3 a restaurant a month at 200, under about £25 a month at 10.

**NEEDS YOUR DECISION (Tom):** (a) whether the working test above is the figure you want; (b) whether to spend about $1.60 on the invoice-reading experiment, which needs a Google Cloud account with a card. Default if no answer: nothing is spent and invoices are typed in.

**For a professional, not this team:** reading an invoice sends a supplier's prices, and so a restaurant's costs, to another company's service. Document AI would process it in the EU, outside the UK; Gemini's endpoints "don't guarantee data residency" and London availability is not confirmed. Whether that is acceptable, what the restaurants' terms must say about it, how long invoices must be kept, and who is responsible for a misread price are questions for a solicitor and an accountant. Draft wording: "PrepLedger would upload photographs or PDFs of restaurants' supplier invoices to Google Cloud, possibly processed outside the UK, to extract prices. Does UK data protection law or our contracts with restaurants restrict this, and what must we tell them?" And: "For how many years must or should an independent restaurant keep supplier invoices?"

## What it changes

- **Q1:** reworded by the product manager: typed in first; reading from a photo or PDF a possible later stage, decided after the accuracy experiment; a person confirms every price either way.
- **Q7:** has a proposed working test awaiting Tom. The running-cost answer for the design as it stands is about £0 to £1 a month at 10 restaurants and about £3 to £41 at 200 without invoice reading (under 1% of income).
- **COST-01:** acceptance criterion can be written for typed entry now.
- **Roadmap and mock-ups:** "photograph the invoice" appears as a later option, not a first-stage feature.
- **Architecture notes for the later plan (does not change the provisional stack):**
  - The stack holds: Cloud Run, Firestore London, Cloud Storage London, Firebase sign-in cost under £45 a month at 200 restaurants on these assumptions, and Cloud SQL's fixed £12 to £24 is the main reason not to choose it at 10 restaurants. The Firestore-or-Cloud-SQL question itself is not settled by this note.
  - The account needs Blaze (a card), so a runaway is possible. Google's spend cap covers only Cloud Run and Gemini today. Firestore, Cloud Storage and Document AI need budget alerts, an application limit and possibly the switch-billing-off message; the devops engineer should plan these.
  - Cloud Run's compute, Firestore reads and outbound data are the three lines to measure in the first spike; keep screens reading only what they show.
  - Invoice file storage grows every month and is the cost to revisit: trigger, more than 500 GB stored or more than £10 a month on storage; remedies are shrinking photos on upload and moving old files to colder storage (prices not read).
  - Revisit triggers: Cloud Run compute over £30 a month or sustained traffic over about 5 requests a second means looking at minimum instances and tuning; Firestore over £25 a month on reads means reviewing queries before any move; invoice reading over £3 a restaurant a month means switching to the batch tier or typed entry.
- **New questions raised:** how long invoices must be kept (accountant); whether sending invoices outside the UK is acceptable (solicitor); whether Gemini 3.1 Flash-Lite is available in London (read the locations page in the console, or ask Tom's brother-in-law, who can see it from an account).
- **Local stand-in for the invoice reader** (for the devops engineer): a fake behind PrepLedger's own "read this invoice" interface that returns fixed made-up lines; it does not reproduce accuracy, cost, delay, or the cap.
