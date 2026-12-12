# Do the records systems a small US PT clinic is likely to use (WebPT, Jane, Prompt, PtEverywhere) let outside software read or write their appointment schedule, and on what terms?

**Date:** 2026-12-12 **Status:** Done (desk research only; several points could not be confirmed) **Feeds:** PRD open question 4 (replace, sit beside or connect) and riskiest assumption 2 (section 9); the mock-ups stage and the first stage of the roadmap.

## In plain words
We wanted to know whether the software a clinic keeps its schedule in will let a product like ours put visits into it or read visits out of it. An "API" is a published way for one program to talk to another. Of the four, none publishes one that lets an outside product both read and write appointments, and a one-person company can get in on none of them today. Jane has an approval-only programme whose appointment access, as far as we could read, is read-only. WebPT, Prompt and PtEverywhere state nothing. We recommend designing the first version to stand on its own, beside the records system, and treating a connection as a later question.

## Question
**Question:** Do the records systems a small US PT clinic is likely to use (WebPT, Jane, Prompt, PtEverywhere) let outside software read or write their appointment schedule, and on what terms?

**Decision it feeds:** PRD open question 4: does Clinic Booking *replace* the scheduling in a clinic's records system, *sit beside* it, or *connect* to it? That shapes every front-desk screen in the mock-ups and the first stage of the roadmap.

**Rule, set before looking:** "Connect" is realistic for a first version only if at least two of the four publish a documented way for an outside product to both read and write appointments, with access a one-person company can actually obtain (a public API or a partner programme with published terms). If fewer than two do, the first version is designed to stand on its own (replace or sit beside), and connection becomes a later-stage question.

**Method chosen:** desk research on the vendors' own pages, about ten searches. Enough, because the rule asks what is published, and a published way in would be on the vendor's pages. It cannot show what a vendor would say to a sales call.

## What was tried
Read (via the page-fetch tool, which returns a summary of the page rather than raw text, so quotes are as reported by it) on 2026-12-12:
- https://developers.jane.app (Jane Developer Platform reference)
- https://jane.app/blog/jane-integrations-our-program-our-partners-and-how-to-work-with-us
- https://jane.app/guide/integrations-hub-faq
- https://webpt.com/integrations and https://webpt.com/partners
- https://www.prompthealth.com/products/emr and https://www.prompthealth.com/features/scheduling
- https://www.pteverywhere.com and https://www.pteverywhere.com/practice-management-software
- https://pteverywhere.com/integrations returned HTTP 404.

Search results only (excerpts): third-party API directories and summaries (supergood.ai, apis.io, API Evangelist, nirmitee.io, truto.one) on WebPT, Jane and Prompt; Jane's calendar-subscription help page (https://jane.app/guide/subscribing-to-your-calendar-for-staff); WebPT's scheduler documentation and ideas forum; PtEverywhere's help-centre listing; Prompt's updates pages.

Not done, by instruction: no sign-ups, developer accounts, demos or contact with any vendor; no signing in to any records system. The WebPT help centre (discover.webpt.com), Jane's partner intake form and each vendor's terms were not opened.

## What was found

### Observed (labels: read = opened the vendor's page 2026-12-12; excerpt = search result or third-party summary; general knowledge = not checked)

**Jane**

| Point | What we saw | How known |
| :--- | :--- | :--- |
| Public API? | "Jane doesn't currently have an open API or provide API keys", with no current plans to offer them. | read, jane.app/guide/integrations-hub-faq |
| Same, from the blog | "we're not launching an open, public API where any product can connect to Jane." The "Jane Integrations" programme is "an official, approval-based, API partner program that's launching soon"; Jane works with a small number of early partners. | read, Jane blog URL above |
| A developer platform exists | developers.jane.app documents endpoints and webhooks. It refers to "the authenticated partner". Whether any outsider can sign in is not stated on the page. | read, developers.jane.app |
| Appointments: read | "Get an Appointment" and "List Appointments" ("one-on-one, group, and class bookings"). | read, developers.jane.app |
| Appointments: write | No create, update or cancel endpoint listed. The blog says "Posting directly into Jane's calendars is not supported." | read, both pages |
| How access is granted | Partner intake form; Jane reviews how the product works, data flow, privacy and support. No fee or contract terms stated on the pages read. | read, Jane blog |
| Lighter options | Webhooks for appointments (partners only). A private iCal feed per staff member, from Jane out to Google/Outlook/Apple calendars; one-way, outside changes do not come back. Feed shows patients by initials by default. Google events can be pulled into Jane as "Busy" blocks. | webhooks: read; iCal and Busy blocks: excerpt of jane.app/guide/subscribing-to-your-calendar-for-staff; one-way: read, integrations FAQ |
| BAA between vendors | Not mentioned on the pages read. The blog points to a document, "The Jane 10: Security Requirements for Vendor Partnerships with PHI", not opened. | read (absence); document title from the blog |

**WebPT**

| Point | What we saw | How known |
| :--- | :--- | :--- |
| Public API? | Not stated. Integrations page describes HL7 messaging (e.g. "WebPT communicates HL7 ADT, BAR, and DFT transactions that will create claims for patients"). The four standard types are inbound patient registration, outbound billing, outbound documentation, inbound documentation. Scheduling is not among them. | read, webpt.com/integrations |
| Appointments read/write | Not stated. | read (absence) |
| How access is granted | "Contact Us to see how we integrate with your current ecosystem"; custom solutions offered. Partners page says "Let's Team Up" and links to a get-started page; no application steps, terms, fees or API mentioned. | read, webpt.com/integrations and /partners |
| Third-party view | No public REST API, developer portal, self-serve keys or webhooks; new integrations start with a sales conversation. | excerpt (third-party analyses; WebPT's own page was not found to say this) |
| Lighter options | Online scheduling is offered through a named partner (Better Healthcare). No calendar feed or export found in WebPT's scheduler documentation; the ideas forum shows users asking for print and copy features. | partner: read; the rest: excerpt |
| BAA between vendors | Not mentioned. | read (absence) |

**Prompt**

| Point | What we saw | How known |
| :--- | :--- | :--- |
| Public API? | Not stated on the EMR or scheduling pages. Directory listings (G2, GetApp) tick an "API" feature without describing it; one API directory profile says Prompt's site shows no developer or API pages. | read (absence); excerpt (listings) |
| Appointments read/write | Not stated. Patients can request visits online and staff approve or decline them before they reach the calendar. | read (online booking, scheduling page); approve/decline: excerpt (Prompt updates page) |
| How access is granted | Not stated. No partner programme page found. | read (absence) |
| Lighter options | Not found. The EMR page mentions a one-time "secure data import" when moving from another system and a billing clearinghouse. No calendar sync found. | read |
| BAA between vendors | Not mentioned. | read (absence) |

**PtEverywhere**

| Point | What we saw | How known |
| :--- | :--- | :--- |
| Public API? | Not stated on the homepage or practice-management page: neither contains "API" or "open API". A search summary claimed "open API" and "Google Calendar sync" banners, but we could not find those words on the pages we opened. Treat as unconfirmed. | read (absence); excerpt (the claim) |
| Appointments read/write | Not stated. The homepage says "Four tools. Zero integration." and "no integrations to maintain", i.e. it sells itself as one system. | read |
| How access is granted | Not stated. "Premium integrations are on Pro" appears in an FAQ, without naming them. | read |
| Lighter options | None confirmed. | read (absence) |
| BAA between vendors | Not mentioned. | read (absence) |

### Concluded (our reading of the above)
- Against the rule: **0 of 4** publish a documented way for an outside product to both read and write appointments with access a one-person company can obtain. Jane comes closest: a documented, read-only appointment interface plus webhooks, behind an approval-only programme with no published terms, and a statement that writing into its calendar is not supported. WebPT's published integrations are HL7 messages for registration, billing and documents, not scheduling. Prompt and PtEverywhere say nothing.
- "Not stated" is not "not possible". WebPT, Prompt and PtEverywhere might offer something privately to a partner. We could not see it and a one-person company would find it only by asking.
- Where outside access exists at all, it is read-only or one-way (Jane), so even the best case would leave the front desk typing bookings into the records system by hand.
- The only lighter option that appears real is Jane's one-way calendar feed out of Jane. Our product cannot use that to learn when the clinic is free in any dependable way, and it carries patient information.

### Not tested
- We did not open WebPT's help centre, Jane's partner intake form, or any partner terms; no vendor was contacted.
- We did not check whether a clinic on any of the four can get at its own schedule by CSV export, or whether Zapier-style connectors exist for them.
- We did not test any product. Everything is what the vendors say publicly today; Jane's programme says it is "launching soon", so its position may change.
- Our market guess (that these four are the ones small clinics use) is Priya's, not checked here. Other systems (for example Clinicient, Raintree, Net Health, or paper) are not covered.
- Page-fetch summaries can omit or misread text; the Jane "read-only" finding in particular should be re-read in a browser before anyone relies on it.

## Decision
**Answer under the rule: no.** Fewer than two of the four meet it (none do). Connection is not realistic for a first version, and becomes a later-stage question.

**Recommendation for the first version: sit beside the records system, standing on its own.** Not replace: the records systems hold notes and billing, which are out of scope, and a clinic will not drop them for a booking tool. Not connect: nothing available to us today.

The trade-off, plainly: **the front desk will enter or confirm a booking in two places** (ours and the records system) unless we make that cheap. That is exactly the risk in assumption 2. It can be reduced, not removed: design the front-desk view so the clinic sees each new booking and the run of visits on one screen it can copy across, and let the clinic say which times patients may book online, so we never need to read their schedule. A calendar feed from our product out to the clinic's own calendar is a candidate, and would have to follow Jane's lesson of showing as little patient detail as possible. These are for the mock-ups to test, not decisions.

If the clinic-conversation findings (below) show double entry is unacceptable, the fallback is to approach one vendor's partner route; Jane's is the only one with a stated process, but it is read-only and not yet open.

## What it changes
- **PRD open question 4:** can be reworded as "sit beside for the first version; connection deferred", pending Priya's agreement. Assumption 2 stays unverified: this note shows the connection route is closed, not that the front desk will accept a second screen. `product-manager` to make the edit; we did not touch the PRD.
- **Open questions 5 and 6** (booking a run of visits; how clinic availability gets in) become more important: with no connection, the clinic must tell our product when it is free.
- **Mock-ups:** design the front-desk screens around "the clinic's schedule lives elsewhere and is not visible to us". Show the double-entry moment honestly and test it.
- **Roadmap, first stage:** no integration work. Put "connect to one records system" as a later stage with a go/no-go tied to the questions below.
- **Architecture:** nothing in the first build should assume a schedule feed from outside; keep the bookings store the product's own.
- **Follow-ups for Priya and clinics (only a conversation settles these):**
  1. Which records system do the first ten target clinics actually use, and is the schedule truly kept there (or on paper, or in a separate calendar)?
  2. Would the front desk run a second place for online bookings, and what would make it tolerable (printed list, calendar feed, a single "copy to records system" step)?
  3. Which of the clinic's staff can ask their vendor for an integration, and have any already done so for another tool?
  4. Priya, from nine years at the desk: which of the four did your clinic use, and what could it export?
- **Possible questions to send to vendors later (only with Priya's yes):** "Does your product let an outside scheduling product create and read appointments for a shared clinic, what are the terms and fees, and do you sign a business associate agreement with such a partner?" The HIPAA side of any such link goes to `hipaa-compliance-expert`.
- **Index:** a row should be added to `research/README.md` (not done here, by instruction).
