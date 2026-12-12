# Domain brief: small independent outpatient physical therapy clinics in the United States

**Date:** 2026-12-06. **Written by:** the set-up session, from web research and the founder's own account.
**Status:** a first pass; verify before a decision depends on it.

Each claim is labeled with how we know it: *(from the founder)*, *(read)* on the primary source,
*(excerpt)* from a search result or a summary of the page, or *(general knowledge)*, meaning not checked.

"Read" here means the page itself was downloaded on 2026-12-06 and the words were seen in it. For
regulations that means the text on eCFR (the government's online Code of Federal Regulations), not a
summary of it. Nothing below has been reviewed by a lawyer.

## In plain words

- Booking in physical therapy is booking a run of visits, usually twice a week for six to eight weeks, not
  one appointment. A product that thinks in single appointments will feel wrong to a front desk.
- The company behind Clinic Booking will handle patient information on behalf of clinics. Under the US
  health-privacy law, HIPAA, that makes it a "business associate" of each clinic, with duties of its own: a
  signed agreement with every clinic, a signed agreement with AWS, security safeguards, and a deadline for
  telling the clinic about a breach.
- On AWS, patient information may only go into the services on AWS's published HIPAA list, and only after
  AWS's standard agreement is accepted. Two services often suggested for small apps are not safe choices
  here (see "What governs it").
- Reminder texts are covered by federal rules of their own. Appointment reminders from a healthcare
  provider are exempt from the consent requirement only if they meet a list of conditions. Carriers also
  make a business register before it can text, and that takes weeks.
- The market already has all-in-one tools for small clinics that include online booking, intake forms and
  reminders. The open question is commercial: will a clinic pay for a front-desk tool on top of, or in
  place of, what its records system already does?
- The founder ran a PT clinic's front desk for nine years. Their account of how the work is done is the
  best source in this brief and comes first.

## How the work is done

**A normal day** *(from the founder)*

- Phones open at 7:30. The front desk spends about half the day on the phone.
- New patients get a paper packet, or a PDF by email that hardly anyone fills in beforehand. They arrive,
  sit with a clipboard for about fifteen minutes, and the therapist starts late.
- Insurance is checked before the first visit, by phone or on the payer's website.
- Most patients come twice a week for six to eight weeks, so booking is really booking a run of visits.

**What goes wrong most** *(from the founder)*

- No-shows and late cancels, mostly around the third or fourth visit, once the patient feels a bit better.
- The visits the insurer authorized run out and nobody notices until a claim is denied.

**Vocabulary** *(from the founder, unless marked)*

| Term | Meaning | Common mistake |
| :--- | :--- | :--- |
| Physical therapy, PT | The field. | Calling it "physiotherapy". Never used here. |
| Evaluation, eval | The first visit. | Calling it an "initial appointment" or "consultation". |
| Plan of care | The course of visits. Medicare's regulation calls it a "plan of treatment" and requires it to state the type, amount, frequency and duration of the services, the diagnosis and the anticipated goals *(read: 42 CFR 410.61(c), eCFR)*. | Treating each visit as unrelated to the others. |
| No-show | Not the same thing as a late cancel. | Lumping the two together in one count. |
| Late cancel | Not the same thing as a no-show. The founder did not say where a clinic draws the line; a notice period set by each clinic's own policy is usual *(general knowledge)*. | Assuming one fixed window for every clinic. |
| Authorization | The number of visits an insurer has approved. They run out. | Tracking visits booked but not visits authorized. |
| Payer | The insurer. | |

**What the founder dislikes about today's tools** *(from the founder)*

- The scheduling in the clinic's records system was built around the therapist's notes, not the front desk.
- Reminders went out as one text the day before, and the patient could not reply to it.

**What research adds**

- No-shows are common and measurable. In a study of one commercial provider with 828 clinics across 26
  states (444,995 patients, 2016 to 2017), 73% of patients missed at least one appointment in a physical
  therapy care episode. This counts any missed visit in an episode; it is not a per-visit rate. *(read:
  abstract of Bhavsar et al., PLoS One, 2021;16(5):e0251336, on PubMed Central, PMC8162651)*
- A 2015 national survey of clinics reported a mean no-show rate of 10.4%, and found that several reminder
  methods together with a 24-hour cancellation policy went with a lower rate than phone reminders alone.
  *(excerpt: search summary of a University of Nevada, Las Vegas thesis; the thesis itself was not read)*
- A 2025 interview study of patients who stopped after the evaluation named reasons including getting
  better at an acceptable rate, access problems, and not seeing the value. It reports reasons, not a
  drop-off percentage. *(excerpt: search summary of Thomas et al., Musculoskeletal Science and Practice)*
- For Medicare patients the plan of care needs a sign-off. The regulation requires outpatient therapy to be
  furnished under a written plan of treatment, established before treatment begins; a physician, nurse
  practitioner, clinical nurse specialist or physician assistant certifies it; and "recertification is
  required at least every 90 days". *(read: 42 CFR 410.61 and 42 CFR 424.24(c), eCFR)*
- Medicare also has a yearly dollar threshold per patient. For 2026 it is $2,480 for PT and
  speech-language pathology combined; claims above it need a billing code called the KX modifier, and are
  denied without it. A separate threshold of $3,000 can trigger a targeted medical review. *(read: CMS
  "Therapy Services" page, section last revised February 2026)*
- Medicare is said to expect a progress report at least once every ten treatment days. *(general
  knowledge: this is from memory of the Medicare Benefit Policy Manual, chapter 15, section 220.3; the
  manual was not read)*
- Private insurers set their own visit limits and authorization rules, and they differ by insurer and by
  plan. *(general knowledge, consistent with the founder's account)*
- Whether a patient needs a doctor's referral before seeing a physical therapist depends on the state.
  *(general knowledge)*
- Insurance can also be checked electronically through a standard transaction between the clinic's system
  and the payer. *(general knowledge; WebPT's pricing page lists "Electronic Benefits Verification" as a
  feature, which was read)*
- Roles in a small clinic: the owner (often a physical therapist), physical therapists, physical therapist
  assistants, the front desk, and billing, which is sometimes done by an outside service. *(general
  knowledge; confirm with the founder)*

## What governs it

| Rule, standard or specification | Published by | Version or date | Mandatory? | What it means for Clinic Booking | Source and how we know (checked 2026-12-06) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| HIPAA, definition of "business associate" (45 CFR 160.103) | US Department of Health and Human Services (HHS) | eCFR text in force on 2026-11-01 | Yes | A person who, on behalf of a covered entity such as a clinic, "creates, receives, maintains, or transmits protected health information" for a regulated function, "practice management" among them, is a business associate. So is "a subcontractor that creates, receives, maintains, or transmits protected health information on behalf of the business associate". The company is the first; AWS is the second. | *(read)* ecfr.gov, title 45, section 160.103. Our reading that it applies to this product has not been confirmed by a lawyer. |
| HIPAA, business associate agreements (45 CFR 164.502(e), 164.504(e), 164.308(b), 164.314(a)) | HHS | as above | Yes | A clinic may let the company handle patient information only with a written contract that meets the listed terms: permitted uses, safeguards, reporting, passing the same terms to subcontractors, return or destruction of the information at the end. The company must get the same assurances in writing from its own subcontractors. | *(read)* ecfr.gov |
| HIPAA Security Rule (45 CFR 164.308, 164.312) | HHS | as above | Yes; the sections open "A covered entity or business associate must" | Among the items read: a risk analysis (required); a named security official; unique user identification (required); an emergency access procedure (required); automatic logoff (addressable); encryption (addressable); audit controls; integrity; authentication; transmission security. "Addressable" is the rule's own word and does not simply mean optional; what it does mean was not read. | *(read)* ecfr.gov. Other sections of the Security Rule were not read. |
| HIPAA, breach notification by a business associate (45 CFR 164.410) | HHS | as above | Yes | After discovering a breach of unsecured patient information the company must notify the clinic "without unreasonable delay and in no case later than 60 calendar days after discovery", with the identity of each person affected as far as possible. A contract with a clinic may set a shorter deadline *(general knowledge)*. | *(read)* ecfr.gov |
| HIPAA, minimum necessary (45 CFR 164.502(b)) | HHS | as above | Yes | Reasonable efforts to limit patient information to the minimum needed for the purpose. It does not apply to disclosures to a provider for treatment. | *(read)* ecfr.gov |
| Proposed overhaul of the HIPAA Security Rule | HHS | Proposed January 2025; not final | Not yet | Reported as pushed back, with final action now projected for July 2027; the current rule stays in force until a final rule takes effect. | *(excerpt)* search summary of trade and law-firm reports dated July to October 2026. The government's own page was not read. |
| HHS guidance for cloud providers, on appointment reminders and on tracking tools on health websites | HHS | not confirmed | Guidance | Could not be opened: hhs.gov returned "403 Forbidden" to every automated request on 2026-12-06. Nothing from these pages is relied on in this brief. | Not read. See "What I could not confirm". |
| AWS HIPAA Eligible Services Reference | Amazon Web Services | "Last Updated: November 16, 2026" | A term of AWS's own agreement | A business associate agrees "not to use these HIPAA Eligible Services for any purpose or in any manner involving Protected Health Information ... without first entering into an AWS business associate agreement". Services not on the list may be used only if they "do not process or store ePHI". On the list: AWS Lambda, Amazon API Gateway, Amazon Aurora, Amazon RDS, Amazon Cognito, Amazon S3, Amazon SES, Amazon SNS, Amazon SQS, Amazon EventBridge, AWS Secrets Manager, AWS KMS, Amazon CloudWatch, AWS CloudTrail, Amazon CloudFront, AWS WAF, Amazon ECS, AWS Fargate, Amazon Bedrock, and "Amazon Pinpoint and End User Messaging" excluding voice messages and the WhatsApp channel. Not on the list: AWS App Runner. Listed only as "AWS Amplify Console": Amplify. | *(read)* aws.amazon.com/compliance/hipaa-eligible-services-reference |
| AWS Business Associate Addendum | Amazon Web Services | page as of 2026-12-06 | Needed before any patient information is on AWS | AWS has a standard addendum, reviewed and accepted through AWS Artifact in the AWS console. | *(read)* aws.amazon.com/compliance/hipaa-compliance |
| FCC rules on automated calls and texts, usually called the TCPA rules (47 CFR 64.1200) | Federal Communications Commission | eCFR text in force on 2026-11-28 | Yes | Automated calls and texts to mobile numbers need prior consent unless exempt. Paragraph (a)(9)(iv) exempts calls and texts "by, or on behalf of, healthcare providers" on conditions: sent only to the number the patient gave; state the provider's name and contact information; limited to listed purposes, "appointment and exam confirmations and reminders" among them; no telemarketing, and no "accounting, billing, debt-collection, or other financial content"; must comply with HIPAA privacy rules; texts of 160 characters or less; one message a day and at most three a week per patient; opt-out by replying STOP, honored immediately. | *(read)* ecfr.gov, title 47, section 64.1200 |
| FCC rule change on withdrawing consent (FCC 26-67, 91 FR 67214) | FCC | Published 2026-10-26; effective 2026-11-25 | Yes | A sender may name an exclusive way to opt out (for texts, replying with one of: stop, quit, end, revoke, opt out, cancel, unsubscribe). An opt-out from one kind of informational message may be treated as applying to that kind only. A sender that names no exclusive way must honor an opt-out made by any reasonable means, within ten business days at most. | *(read)* federalregister.gov, document 2026-21821, and the amended text on ecfr.gov |
| Court rulings on how far the FCC's reading binds courts | US Supreme Court | date not checked | Affects risk | A decision is reported to let federal courts interpret the texting law for themselves instead of deferring to the FCC, which makes the healthcare exemption less certain protection. | *(excerpt)* search summary of a law-firm article. The decision was not read. |
| Carrier registration for business texting ("10DLC", meaning ten-digit long code) | Mobile carriers, through an industry body called the Campaign Registry; AWS runs the process for its customers | AWS page as of 2026-12-06 | Yes in practice, to text from an ordinary ten-digit number | For a US company AWS gives the expected times as: register the company 1 to 2 business days; vetting 1 to 2 business days; register the campaign up to 4 weeks; request the number up to 10 days. There are registration and monthly fees. | *(read)* AWS End User Messaging SMS user guide, "United States 10DLC registration". The fee amounts were not read. |
| Medicare rules for outpatient therapy (42 CFR 410.61, 424.24(c)); yearly thresholds | Centers for Medicare and Medicaid Services (CMS) | eCFR text in force on 2026-11-01; CMS page revised February 2026 | For clinics that bill Medicare. The product does not bill. | Background for the plan of care, its 90-day recertification and the yearly threshold. Useful if the product ever tracks them. | *(read)* ecfr.gov and cms.gov, as cited above |
| State health-privacy laws and state physical therapy practice laws | Each state | not checked | Varies | Rules differ between states. Which states the first clinics are in is an open question. | *(general knowledge)* Nothing was read. |
| Web accessibility (WCAG 2.2, level AA) | World Wide Web Consortium | not checked | A target the team sets; whether it is a legal duty for these clinics was not researched | Patient-facing screens should be usable by people with disabilities. | *(general knowledge)* |

## Who buys, and how

- The clinic pays, as a monthly subscription per clinic. The price is not set. *(from the founder)*
- In a clinic of one to five therapists the buyer is probably the owner, who is often a physical therapist,
  and the daily user is the front desk. *(general knowledge; confirm with the founder and with real
  clinics)*
- What they check first was not established by this research. Likely candidates: whether it works with
  the records system they already have, whether the company will sign a business associate agreement, and
  the price next to the tools below. *(the set-up session's reading, not a finding)*
- Competitors publish monthly prices and offer a demo or a sign-up from the pricing page, so buyers are
  used to seeing a price before a conversation. *(read: the three pricing pages below)*
- Market size: one market report puts the number of outpatient PT clinics in the US at 38,000 to 40,000,
  and other sources say most belong to independent practices or small regional groups. *(excerpt: search
  summaries of market-research and vendor sources; low rigor; the figures disagree with each other)*
- The American Physical Therapy Association (APTA) lists a 2026 report titled "State of Private Practice
  Outpatient Physical Therapy". *(read: the page's title only; the report's contents were not read)*

## What already exists

| Product | Who it is for | How it charges | What it has taught buyers to expect | Source and how we know (checked 2026-12-06) |
| :--- | :--- | :--- | :--- | :--- |
| Jane | Clinics in several health professions *(general knowledge; not on the page read)* | Plans named Balance, Practice and Thrive at USD $59, $79 and $99 a month. Balance is one practitioner and 20 appointments a month. Practice includes one full-time practitioner, with a charge for each one added. | Online booking, intake forms, email reminders and "unlimited, free SMS appointment reminders" in the price. | *(read)* jane.app/pricing |
| PtEverywhere | Physical therapy practices | Plans at $49, $149 and $199 a month. The first therapist is included; more therapists cost $75 each for seats 2 to 5, $60 for 6 to 10, and $50 from 11. An add-on for insurance claims at $39 a therapist. | Online booking, automated reminders, a patient portal with intake, and two-way secure chat, sold together with the records system. | *(read)* pteverywhere.com/pricing |
| WebPT | Outpatient rehab therapy practices *(general knowledge; not on the page read)* | "Plans from $79/mo – $249/mo per provider"; a demo is needed for an exact price; per-provider or per-visit pricing. | Digital patient intake, automated appointment reminders and electronic benefits verification as parts of a records system. | *(read)* webpt.com/pricing |
| Prompt | Physical therapy practices | Price on request. | Self-scheduling, recurring visits and reminders. | *(excerpt)* search summary of software-review sites; the company's own site was not read |

The obvious gap, on the founder's account: these products are built around the therapist's notes. None
of the pages read today says it books a run of visits for a plan of care in one step or warns the front
desk when authorized visits are running out; none says it does not, either. Whether the gap is real has
to be checked by looking at each product, not its pricing page.

## What I could not confirm

These are the first things to check.

1. **That the company is a business associate, and what its agreement with clinics should say.** The
   regulation's text was read and seems clear, but applying it is a legal judgment. Take it to a lawyer
   who works with healthcare software companies.
2. **HHS's own guidance.** The pages for cloud providers, appointment reminders and website tracking tools
   could not be opened today. Someone should read them in a browser.
3. **The proposed Security Rule changes.** The status (final action projected for July 2027) comes from
   search summaries dated up to October 2026.
4. **Whether the texting exemption covers every message the product will send**, and how courts treat it
   now. The regulation was read; the court decision was not. A reminder that mentions a balance due would
   fall outside the exemption as written.
5. **Who registers for texting**: the company once for all clinics, or each clinic. The AWS page does not
   answer that for a product sending on behalf of many clinics.
6. **Whether Amazon EventBridge Scheduler and the newer AWS Amplify features are covered by the HIPAA
   list.** The list names "Amazon EventBridge" and "AWS Amplify Console" only.
7. **AWS prices.** No price page was read except AWS Budgets, so there is no monthly cost estimate yet.
8. **The market size and the share of independent clinics.** Search summaries of low-rigor sources.
9. **Medicare's ten-treatment-day progress report**, and everything marked general knowledge above.
10. **How clinics really choose and buy software**, and whether the gap described above is real. Only
    conversations with clinic owners and front-desk staff will settle this.
11. **State rules.** Not researched. Depends on which states come first.
