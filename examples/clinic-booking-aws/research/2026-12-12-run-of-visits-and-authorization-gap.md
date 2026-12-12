# Do Jane, PtEverywhere, WebPT and Prompt already book a run of visits for a plan of care in one step, and warn the front desk when authorized visits are running out?

**Date:** 2026-12-12 **Status:** Done **Feeds:** what the clickable mock-ups show as the thing that makes the product different; what the roadmap puts first; PRD open questions 5 and 11 and assumption 1.

## In plain words
- We wanted to know whether the "obvious gap" in the domain brief is real: do the tools a clinic could buy today already book a whole plan of care in one go, and already warn the front desk before authorized visits run out?
- Result: both are **partial**, not a clear gap and not solved. Two of the four products document each one, and they are not the same two. Prompt documents both. Jane documents a repeat-booking tool but no warning. WebPT documents the warning but not repeat booking. PtEverywhere documents neither.
- Biggest surprise: Prompt (a PT records system) says it does the thing we assumed nobody did. Do not show "books the whole run" or "warns when authorized visits run low" as unique. Both are close calls: one more vendor page found could move either to "not a gap".
- Recommendation: do not make either capability the headline difference. Show them, but build the difference on what the founder said the other tools get wrong: a schedule built for the front desk, a patient who can reply, a form the patient finishes on a phone. Then take the question to real front desks (see the end).

## Question
Do Jane, PtEverywhere, WebPT and Prompt already (a) let the front desk book a run of visits for a plan of care in one step (for example "twice a week for six weeks"), and (b) warn the front desk when a patient's authorized visits are running out?

Decision it feeds: what the mock-ups show as the difference, and what the roadmap puts first.

**Rule, set before looking.** For each product and each capability, record *documented yes*, *documented no* or *not stated*. A capability is "a real gap" if at most one of the four products documents it; "not a gap" if three or four do; "partial" otherwise. Not changed after reading.

Meaning of the labels used here: *documented yes* = the vendor's own page (opened today) says the product does it. Anything known only from a search result or a summary is *(excerpt)* and does **not** count as documented. Review sites would count as excerpt (none were used).

## What was tried
Desk research on vendors' own pages, 2026-12-12, nine web searches and about twenty page fetches. No trials, accounts, demos or contact with anyone. Nobody used any product.

Pages opened (all dated 2026-12-12):
- Jane: jane.app/guide/recurring-appointments; jane.app/guide/prior-authorizations-us-insurance; jane.app/guide/creating-a-patient-insurance-policy-us.
- WebPT: webpt.com/scheduling; webpt.com/products/scheduling; discover.webpt.com/docs/authorizations-alerts-and-reporting; discover.webpt.com/docs/webpt-scheduler-online-scheduling. (help.emr.webpt.com/article/2060-checking-authorizations-from-the-scheduler would not load: a TLS error. WebPT's official alternative, discover.webpt.com, was used. The help article's content was not seen.)
- PtEverywhere: pteverywhere.com/practice-management-software/physical-therapy-scheduling-software/; pteverywhere.com/pt-messaging-reminders. Its own help centre was not found by search; its blog and "media" pages appeared only as search excerpts.
- Prompt (promptemr.com now redirects to prompthealth.com): prompthealth.com/blog/physical-therapy-online-scheduling (published 2022-05-19, page shows updated 2026-08-26); .../updates/whats-new-in-prompt-may-2026; .../updates/whats-new-in-prompt-june-2026; .../product/scheduling; .../product/plan-of-care-compliance; .../solutions/front-desk-office-manager. Prompt's help centre ("Prompt University" course on scheduling multiple visits and authorization management) was seen only as a search listing; its content was not opened.

Caveat on method: the page fetcher returns an answer to a question I ask of the page, not the raw page. Quotes below are what it reported the page says. I did not see the pages in a browser.

## What was found

### Observed: capability table

| Product | (a) Front desk books a run of visits in one step | (b) Warns front desk when authorized visits run low |
| :--- | :--- | :--- |
| **Jane** | **Documented yes**, but as a general repeat tool, not tied to a plan of care. *(read: jane.app/guide/recurring-appointments)* | **Not stated.** The guide says Jane "doesn't send notifications when a prior authorization is close to expiring" and records visits "by number, not by CPT units". No low-visits warning is described. A policy page mentions that if visit maximums are set, staff "may run into a screen or popup". *(read: prior-authorizations and creating-a-patient-insurance-policy guides)* |
| **PtEverywhere** | **Not stated.** One of its blog posts is reported to mention "recurring scheduling" with no detail. *(excerpt, search summary; not opened)* The scheduling page opened says nothing about series or plan of care. *(read)* | **Not stated.** The only "remaining sessions" wording is for prepaid packages, not insurance authorizations. *(read: scheduling page)* |
| **WebPT** | **Not stated.** Scheduler pages found describe one appointment at a time and a copy-and-paste action. *(excerpt of discover.webpt.com search result.)* The two marketing pages opened do not mention recurring visits. *(read)* One search summary said a product page describes a recurring feature; the page opened did not show it, so it is not counted. | **Documented yes.** Scheduler alerts "for authorization expiration, remaining visits, and units left". *(read: webpt.com/scheduling)* Chart alerts default to "two visits remaining", under 10 units, or expiring within 7 days (SOAP 2.0, the chart format; unit alerts need WebPT Billing). *(read: discover.webpt.com authorizations-alerts page.)* |
| **Prompt** | **Documented yes.** "You can now bulk schedule recurring weekly or bi-weekly visit series in one step." *(read: May 2026 update.)* The patient side "guides the patient to book the correct number of appointments per week according to their PT's plan of care" and lets patients "book multiple follow-up visits in a single booking flow". *(read: 2022 blog, page updated 2026-08-26.)* | **Documented yes, with a caveat.** "Prompt also tracks scripts, authorizations, and annual visit limits for each case" *(read: front-office page)*, and unit-based authorizations with "alerts before unit limits are exceeded", by visit, unit or both *(read: June 2026 update)*. The low-visits colour-coded alert wording ("green, yellow, red") came from a search summary only *(excerpt)*. The front-office page itself says nothing about low or expiring alerts. |

### Observed: the two specific details asked about

- **Clicks for recurring booking.** Jane's guide gives steps, not a click count: pick the appointment, click the arrows beside "Copy/Move", choose days of the week and an end date, review the list (each marked Available, Conflict or Staff Member Unavailable), resolve conflicts, book. About five steps. Needs shifts to exist on those dates; up to one year ahead; admin-only, so clients cannot book recurring visits online; one summary email, not one per visit. *(read)* Prompt: "in one step", no count given. *(read)* WebPT, PtEverywhere: nothing found.
- **Authorization: visits used vs scheduled.** Not settled for any product. WebPT: hovering over an appointment shows "Authorized visits used" and the expiry date *(excerpt: search summary of WebPT help text)*; the authorizations page opened does not say whether "visits left" counts used, scheduled or both *(read)*. A WebPT Ideas-portal reply, seen only as an excerpt, says the scheduler cannot block booking past the authorized count and that remaining scheduled visits is "not currently planned" (undated user-request threads, may be out of date). Jane: counts by number, how not stated *(read)*. Prompt, PtEverywhere: not stated.

### Observed: the other tasks a customer would compare

| Task | Jane | PtEverywhere | WebPT | Prompt |
| :--- | :--- | :--- | :--- | :--- |
| Patient books online | Yes for single visits; recurring is admin-only. *(read)* | "Patients pick provider, service type, and time, 24/7." *(read)* | Patients request an eval or follow-up; staff must confirm. New patients without a chart must be added first. The page says online scheduling "is not currently available as an add-on" *(read: discover.webpt.com)*. | From the clinic's website, emails or texts, no account needed; changes and cancels go through the clinic by phone. *(read)* |
| Run of visits booked by the patient | No. *(read)* | Not stated. | Page does not say. *(read)* | Yes, in a single flow, per plan of care frequency. *(read, 2022 blog; whether this is current was not checked)* |
| Reminders the patient can reply to | Not checked today. (Pricing page, read 2026-12-06, says free SMS reminders; replies not covered.) | Yes: "Patients confirm, cancel, or reschedule directly from the message", into a chat "not a no-reply number"; sent 72, 24 and 2 hours before. *(read)* | Automated text, phone and email; replies not stated. *(read)* | Automated text and email; the page "describes outbound messages only". *(read)* |
| Intake forms before the visit | Not checked today (pricing page lists them). | "Customizable intake forms collected at time of booking." *(read)* | Digital intake forms stored in the chart. *(read)* | Digital forms sent so patients "fill them out on their own device prior to the visit". *(read)* |

### What was not tested
Nobody used any product. No help centre was read in full: Prompt's and PtEverywhere's help sites were not found or opened, and WebPT's old help article did not load. So "not stated" means "not on the pages opened today", not "the product cannot". Marketing pages and release notes are weaker evidence than a user guide of how a feature behaves on a bad day (a series that runs past the authorized visits; a patient who cancels the fourth visit). Whether these features are in each vendor's cheapest plan was not checked. Prompt's "plan of care under-scheduling" nudges are a "Prompt Plus" feature *(read)*; the same question for the others was not asked.

### Concluded (reading of the evidence, not observed)
- Prompt is the closest to what the founder described, and on the vendor's own words it targets the plan of care directly. It is a PT records system, so it competes with the clinic's records system, not just with booking.
- WebPT's strength is the warning, in the records system and the scheduler; it shows nothing found about booking a run. Its patient-facing booking is staff-confirmed and, per its own help page, not sold as an add-on today.
- Jane's repeat tool is generic: it will book "Tuesdays and Thursdays until the 12th", but nothing found ties it to the plan of care or to authorized visits.
- PtEverywhere's documented edge on the pages read is the reply-able reminder and intake at booking.
- None of the four is shown to count visits **used** against **scheduled** and warn on both. That detail is the real unknown, and is where a gap may remain. It is a hypothesis from absence, not a finding.

## Decision
Under the rule:

| Capability | Documented yes | Result |
| :--- | :--- | :--- |
| (a) Book a run of visits in one step | Jane, Prompt (2 of 4) | **Partial** |
| (b) Warn when authorized visits run low | WebPT, Prompt (2 of 4) | **Partial** |

Neither is "a real gap". Both are close to the line on either side. If PtEverywhere's "recurring scheduling" blog excerpt and the WebPT "recurring" summary were confirmed on the vendors' own pages, (a) would become "not a gap" (three or four). If Jane's or Prompt's warning proved weaker than the wording suggests, (b) would drop toward "a gap". The rule was not changed.

Recommendation: do not put "books the whole plan of care" or "warns when authorizations run out" at the centre of the mock-ups as the thing nobody else does. A clinic owner who has seen Prompt or WebPT will say "mine does that". The accurate claim today is narrower: one product can book a run, a different one can warn, and none of the pages opened tied the two together for a small clinic's front desk (a run that stops at the authorized visit count, with used and scheduled shown separately). Whether that is worth building depends on whether front desks say it is a problem in the product they already use.

## What it changes
- **PRD assumption 1** (a clinic will pay when Jane, PtEverywhere and WebPT already include booking, intake and reminders): the list is incomplete without Prompt, and Prompt is the strongest overlap found. Add it to the competitor set in the PRD and the domain brief's "What already exists" table, and replace the brief's last paragraph ("the obvious gap") with this finding. (The coordinator will edit those; not edited here.)
- **Open question 5** (does a patient book the whole run, or only the eval?): two products show the whole run done by the front desk, and one (Prompt) lets the patient book several follow-up visits at once. So booking a run is not unusual, and the open question is about what clinics want, not what is possible. Priya to ask.
- **Open question 11** (authorized visits in or out): the warning exists in at least two products. If it is in, it is match-the-market, not a difference. If it is a records-system feature in every case found (WebPT chart, Prompt per case), it also depends on open question 4, whether Clinic Booking sits beside the records system. A warning that cannot see the records system's authorization data would mean typing visit counts twice.
- **Open question 4** is made more important, not less: every warning found lives inside a records system.
- Where a mock-up can still differ, on the evidence read: reminders a patient can reply to (only PtEverywhere documents it; Prompt and WebPT pages show outbound only), a phone-first intake the patient finishes before arrival (all three records systems say they have forms, so completion rate is the claim to test, assumption 3), and a front-desk view of the run (used vs scheduled).
- Wording care for mock-ups: a no-show and a late cancel must stay apart on any "visits used" screen; none of the pages opened says how the four products treat them. Not checked.

### Follow-up questions
For Priya, to take to real front desks (not answerable from vendor pages):
1. "In the system you use now, when you book a patient's twice-a-week run, how many steps is it, and does it stop or warn you when the run goes past the authorized visits?"
2. "Does the warning count visits already done, or visits already on the schedule? Which do you need?"
3. "When a patient cancels visit four, what do you do with the authorization count?"
4. Which of the four, if any, do the first ten clinics use, and which plan are they on?

For the next desk pass, if it is wanted (about the same effort): open Prompt University and the Prompt scheduling help; find PtEverywhere's help centre or ask a customer for a screenshot; read WebPT's "authorizations in the scheduler" article in a browser; read Jane's authorization guide in full for what the visit maximum popup does. Hands-on use needs a trial or a clinic's own login, which is outside this experiment's limits and needs Priya's yes.

Labels used above: *(read)* is the vendor's own page opened 2026-12-12 through the fetch tool's summary; *(excerpt)* is a search result; nothing here is *(general knowledge)* except where stated.
