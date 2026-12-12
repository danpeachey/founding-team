# For reminder texts sent on behalf of many small clinics: who registers with the carriers, what it costs and how long it takes, and what may a reply-able reminder say and how often?

**Date:** 2026-12-12. **Status:** Done (desk research; one point needs AWS Support and one needs a lawyer).
**Feeds:** the reminder wording and count in the mock-ups (next stage); PRD open questions 9 and 10; REMIND-01;
PRD section 9 assumption 5; whether texting registration starts early in the roadmap; whether the texting
cost fits a subscription near competitors' $79 to $199 a month.
**Written by:** `legal-privacy-advisor`. I am not a lawyer and this is not legal advice.

## In plain words

- **TCPA** is the federal law on automated calls and texts, enforced through the FCC's rules (47 CFR
  64.1200). **10DLC** ("ten-digit long code") is the carriers' registration system for businesses texting
  from an ordinary ten-digit number.
- **Who registers:** the documents I read do not settle this. They point toward each clinic being
  registered as its own "brand", with the company acting as the software platform ("reseller"), but nothing
  says so outright. One AWS Support case would settle it. **Cost (AWS price page):** small, about $3 to $11
  a month per registration plus per-message charges. **Time:** at least 5 to 8 weeks for the first
  registration, so it has to start early.
- **What a reminder may say:** the FCC's healthcare exemption is narrower than it looks. It caps texts at
  three a week, does not clearly cover intake links or missed-visit texts, and only applies if the text is
  not "counted against" the patient's plan limits. **Recommendation:** ask for the patient's consent to
  texts on the booking form, then design the messages to stay inside the exemption's limits anyway. In
  practice that means one confirmation when booked, one reply-able reminder the day before each visit, and
  the word "cancel" never used as a reply keyword.

## Question

**The question:** For reminder texts sent to patients on behalf of many small clinics: who has to register
with the carriers (the company once, or each clinic), what does that cost and how long does it take, and
what may a reminder that the patient can reply to (confirm, cancel, ask to rebook) say and how often?

**The decision it feeds:** the wording and number of reminders in the mock-ups; PRD open questions 9 and 10;
whether texting registration must start early in the roadmap; whether the cost fits the subscription price.

**The rule, set before looking (2026-12-12):**

- *Who registers* is settled only if AWS's own End User Messaging SMS user guide, or the Campaign
  Registry's or carriers' own published material, states how a software company sending on behalf of many
  client businesses must register. Otherwise it is "not settled by reading", and the note says what would
  settle it.
- *Cost and time:* fees and durations only as read on the primary page, with the date. Anything else is an
  excerpt.
- *What a reminder may say:* answered from the text of 47 CFR 64.1200(a)(9)(iv) and (a)(10) to (12) as read
  on eCFR. Each of seven message types is classed as fitting the exemption as written, needing consent
  instead, or unclear. The note also says whether consent makes the exemption's limits moot, and what the
  consent wording must cover.
- *The court decision:* read the opinion or syllabus on an official source and say what it does to reliance
  on the exemption.

Labels: *(read)* means the primary source was opened on 2026-12-12 and the words were seen, with the URL;
*(excerpt)* means a search result or a summary; *(general knowledge)* means not checked.

## What was tried

Desk research, about six web searches and fifteen page fetches on 2026-12-12. Desk research is enough
because every part of the question is answered by a published text or by its absence. Where the text is
silent, the next step is a question to AWS or to a lawyer, not more reading.

| Source | URL | What I had |
| :--- | :--- | :--- |
| 47 CFR 64.1200, current text | `https://www.ecfr.gov/current/title-47/chapter-I/subchapter-B/part-64/subpart-L/section-64.1200` redirected to a bot-block page (`unblock.federalregister.gov`). I read the same text through eCFR's own rendering service, `https://www.ecfr.gov/api/renderer/v1/content/enhanced/current/title-47?part=64&section=64.1200` | The regulation text, delivered by my fetch tool as verbatim quotes of up to 125 characters, which I requested piece by piece so that every word of (a)(1) lead-in, (a)(1)(iii) and (iv), (a)(2), the (a)(9) lead-in, (a)(9)(iv)(A) to (H), (a)(10) to (12) and (f)(9) was covered. The page showed no "up to date as of" date. The latest amendment cited was "91 FR 67219, Oct. 26, 2026", which is FCC 26-67. |
| McLaughlin Chiropractic Associates, Inc. v. McKesson Corp., No. 23-1226 | Docket: `https://www.supremecourt.gov/docket/docketfiles/html/public/23-1226.html`. Slip opinion: `https://www.supremecourt.gov/opinions/24pdf/23-1226_1a72.pdf` | The docket page, and the PDF itself, page images. I read the syllabus (pp. 1 to 3), opinion pp. 1 and 4 to 6, and pp. 18 to 22. I did not read opinion pp. 7 to 17 or the dissent. |
| AWS, "United States 10DLC registration" | `https://docs.aws.amazon.com/sms-voice/latest/userguide/registrations-10dlc.html` | The page |
| AWS, "10DLC brand registration form" | `https://docs.aws.amazon.com/sms-voice/latest/userguide/registrations-10dlc-company.html` | The page |
| AWS, "10DLC campaign registration form" | `https://docs.aws.amazon.com/sms-voice/latest/userguide/registrations-10dlc-register-campaign.html` | The page |
| AWS, "Registration support" | `https://docs.aws.amazon.com/sms-voice/latest/userguide/registration-help.html` | The page's opening only; its subpages were not read |
| AWS End User Messaging pricing | `https://aws.amazon.com/end-user-messaging/pricing/` | A summary with verbatim quotes of the fee lines |
| The Campaign Registry, Resources and FAQ | `https://www.campaignregistry.com/resources/` | A summary with verbatim quotes. Footer "© 2025". Linked files are named for April and July 2026. |
| AWS Messaging blog, "SMS Onboarding for SaaS, ISV, and Multi-Tenant Applications with AWS End User Messaging" | `https://aws.amazon.com/blogs/messaging-and-targeting/sms-onboarding-for-saas-isv-and-multi-tenant-applications-with-aws-end-user-messaging` | **Not read.** The fetch returned only site navigation. What I know of it is a search excerpt. |
| CTIA Messaging Principles and Best Practices | No official copy found | **Not read.** Search excerpts only. |
| Twilio, Telnyx, Vonage ISV and reseller guides | developer and support pages from search results | **Excerpt only.** They describe other providers' processes, not AWS's. |
| FCC 26-67, 91 FR 67214 | federalregister.gov, document 2026-21821 | Not re-read today. The domain brief read it on 2026-12-06. Today I read the amended rule text it produced, on eCFR as above. |

## What was found

### Observed

**A. The FCC rule (47 CFR 64.1200) *(read, eCFR rendering service, 2026-12-12)***

- (a)(1) forbids calls using an autodialer or an artificial or prerecorded voice "(other than a call made
  for emergency purposes or is made with the prior express consent of the called party)" to, under
  (a)(1)(iii), "any telephone number assigned to a ... cellular telephone service". (a)(1)(iv) adds: "A
  person will not be liable for violating the prohibition in paragraph (a)(1)(iii) of this section when
  making calls exempted by paragraph (a)(9) of this section."
- The (a)(9) lead-in exempts calls "provided that the call is not charged to the called person or counted
  against the called person's plan limits on minutes or texts." It also says "the term 'call' includes a
  text message".
- (a)(9)(iv) covers "Calls made by, or on behalf of, healthcare providers, which include ... other
  healthcare professionals, provided that all of the following conditions are met":
  - (A) "sent only to the wireless telephone number provided by the patient";
  - (B) "must state the name and contact information of the healthcare provider";
  - (C) "strictly limited to those for the following purposes: appointment and exam confirmations and
    reminders, wellness checkups, hospital pre-registration instructions, pre-operative instructions, lab
    results, post-discharge follow-up intended to prevent readmission, prescription notifications, and home
    healthcare instructions";
  - (D) "must not include any telemarketing, solicitation, or advertising; may not include accounting,
    billing, debt-collection, or other financial content; and must comply with HIPAA privacy rules";
  - (E) "160 characters or less in length for text messages";
  - (F) "A healthcare provider may initiate only one message (whether by voice call or text message) per day
    to each patient, up to a maximum of three voice calls or text messages combined per week to each
    patient";
  - (G) "text messages must inform recipients of the ability to opt out by replying 'STOP,' which will be the
    exclusive means by which consumers may opt out of such messages";
  - (H) "A healthcare provider must honor opt-out requests immediately."
- (a)(10), as amended by FCC 26-67: a person "may revoke prior express consent ... to receive calls or text
  messages made pursuant to paragraphs (a)(1) through (3)". Callers may name as the exclusive method
  "replying to an incoming text message with any one of the following standardized words: 'stop,' 'quit,'
  'end,' 'revoke,' 'opt out,' 'cancel,' or 'unsubscribe'". If they do, they must recognize "the use of any of
  the standardized words as a valid revocation request". Revocations "must be honored within a reasonable
  time not to exceed ten business days". Callers "may interpret a revocation request made in response to an
  informational call or text message ... as applying only to the specific category of informational
  robocalls and text messages to which the revocation was directed".
- (a)(11): callers that name no exclusive method "must process revocation requests made by any reasonable
  means", also within ten business days.
- (a)(12): a text "confirming a request to revoke consent ... does not violate paragraphs (a)(1) and (2) ...
  as long as the confirmation text merely confirms the text recipient's revocation request and does not
  include any marketing or promotional information". If it is sent "within five minutes of receipt, it will
  be presumed to fall within the consumer's prior express consent."
- (a)(2): messages that include "an advertisement or constitute telemarketing" need "prior express written
  consent", except "a call that delivers a 'health care' message made by, or on behalf of, a 'covered
  entity' or its 'business associate'" as defined in HIPAA. (f)(9) defines prior express written consent:
  a signed written agreement (electronic signatures count) naming the number, with a disclosure that
  signing is not a condition of purchase.
- (a)(10) to (12) do not mention (a)(9). Exempt messages are not made under consent, so their opt-out
  rule is (a)(9)(iv)(G) and (H): STOP, honored immediately.

**B. The Supreme Court decision *(read: syllabus and parts of the slip opinion, supremecourt.gov,
2026-12-12)***

- It is *McLaughlin Chiropractic Associates, Inc. v. McKesson Corp.*, No. 23-1226, decided June 20, 2025,
  6 to 3 (Kavanaugh, J.). The brief's guess was right.
- Syllabus, "Held": "The Hobbs Act does not bind district courts in civil enforcement proceedings to an
  agency's interpretation of a statute. District courts must independently determine the law's meaning
  under ordinary principles of statutory interpretation while affording appropriate respect to the
  agency's interpretation."
- Opinion, footnote 1: "enforcement proceedings" "includes both (i) enforcement actions brought by the
  Government and (ii) civil suits brought by private parties".
- Opinion, p. 21: "The District Court is not bound by the FCC's interpretation of the TCPA."
- The case was about an FCC *interpretation* (of "telephone facsimile machine"). In the pages I read, the
  Court does not say whether the same applies to an exemption the FCC adopts under authority Congress gave
  it. I did not read opinion pp. 7 to 17, where that could be discussed. That the healthcare exemption rests
  on such a grant of authority, 47 U.S.C. 227(b)(2)(C), is *(general knowledge)*.

**C. Carrier registration through AWS *(read, docs.aws.amazon.com and aws.amazon.com, 2026-12-12)***

- "A 10DLC phone number is registered for use by a single sender and for a single use case." (10DLC
  overview)
- Brand form: "Before you can request a 10DLC phone number, you must register your company or brand."
  "You need to register your company per each AWS account and AWS Region that will use the company." The
  legal name must match the tax ID, and "The legal company name, EIN, and physical address that you enter
  must all match the company information that is registered with the IRS." There is a field for "Doing
  Business As (DBA) or brand name".
- No page of the AWS user guide that I read mentions ISVs, resellers, SaaS platforms, or sending on behalf
  of other businesses. A search of docs.aws.amazon.com found none either. That last point is an
  *(excerpt)*: a search result, not a full read of the guide.
- Times on the overview page: register the brand 1 to 2 business days; vetting 1 to 2 business days;
  register the campaign "Up to 4 weeks"; request the number "Up to 10 days". The same page says
  "Associating a phone number with a 10DLC campaign can take approximately 14 days". **The campaign form
  page says something different:** "Reviews are triggered when a number is associated to a 10DLC campaign.
  Reviews take at least 4 to 6 weeks to process."
- What the campaign form requires: public terms and conditions and a privacy policy; a description of the
  opt-in workflow; and a screenshot or mock-up of it. The opt-in point must show the "Program (brand) name",
  a "Message frequency disclosure", "Customer care contact information", "Opt-out information" and a
  "'Message and data rates may apply' disclosure". It also requires real sample messages ("Don't use
  placeholder text") and HELP and STOP responses of 160 characters or fewer: "The US mobile carriers
  require you to provide responses to both of these keywords." Public link shorteners such as Bit.ly "are
  not allowed", but shorteners on a custom domain are.
- Use cases offered include "Account Notifications", "Customer care", "Mixed" and "Low Volume". The list
  has no healthcare or "agents and franchises" use case.
- Fees, from the pricing page as quoted *(read, summary with verbatim lines)*:
  - Company registration: "$4.50 one-time fee per company".
  - Company vetting: "$41.50 one-time-fee per vetting request" (optional; raises throughput).
  - "$10 per regular 10DLC campaign, $2 per low-volume 10DLC campaign" a month.
  - "$1 per 10DLC phone number" a month.
  - A "$50 one-time campaign activation fee required by T-Mobile", which "will be postponed until further
    notice".
  - Toll-free number "monthly lease price of $2".
  - The per-message price for US texts was not on the page text; it sits in a pricing tool and a CSV I
    did not open. **Not read.**
- Toll-free numbers are another route: "Suitable for transactional and lower-volume use cases."
  (Registration support page.) I did not research them further.

**D. The Campaign Registry *(read, campaignregistry.com/resources, summary with verbatim quotes,
2026-12-12)***

- A "Reseller" is "an entity (typically another messaging platform) that sits between a CSP and the brand
  being registered ... For example: Brand -> Reseller -> CSP. In this instance, the CSP is the one
  registering the brand into TCR on behalf of one of their customers who is a reseller." A CSP (Campaign
  Service Provider) is a messaging platform such as AWS.
- When a campaign is registered for a reseller, "you must enter your reseller in the appropriate field in
  the 'Other Responsible Parties' section."
- "Throughput is determined based on who is sending the message (the Brand) and what is being sent (the
  Campaign)."
- The page does not define "Brand". It does not say which entity should be the brand when a platform sends
  in a client business's name.

**E. Excerpts only (not primary for this question)**

- Twilio, Telnyx and Vonage tell software companies to register each customer as its own brand, with the
  software company recorded as reseller or ISV. Telnyx: "Each of your customers needs their own brand
  registered with TCR". Vonage: a reseller "needs to create multiple 10DLC brands on behalf of their
  customers". *(excerpt)*
- AWS's SaaS and ISV blog post is reported to say that when "the Customer authorizes you to send messages
  on their behalf, you own the relationship with the end-user and the registration". *(excerpt: search
  summary; the post would not load)*
- CTIA's Messaging Principles and Best Practices: the latest edition appears to be May 2023. Carriers are
  reported to enforce it on business texting. *(excerpt)*

**F. Not read today:** the full slip opinion and dissent; the FCC's own orders adopting the healthcare
exemption (2015) or explaining "free to end user"; the CTIA guidance itself; AWS's per-message price; any
state law. State "mini-TCPA" laws (for example Florida, Oklahoma, Washington, and any Ohio law) are **not
researched**.

### Concluded

**1. Who registers: not settled by reading.**

- The AWS user guide says nothing about a company texting on behalf of other businesses.
- The Campaign Registry describes a "Brand -> Reseller -> CSP" chain, which fits Clinic Booking as the
  reseller and each clinic as a brand. It ties throughput to "who is sending the message (the Brand)". But
  it does not say the clinic must be the brand.
- Three other providers say it plainly *(excerpt)*.
- The FCC rule points the same way. The exemption is for messages "by, or on behalf of, healthcare
  providers" that "state the name ... of the healthcare provider". So each message must be in the clinic's
  name, and a single brand registered as Clinic Booking would be sending in someone else's name.

My best reading is one brand per clinic (that clinic's legal name and EIN), with Clinic Booking recorded
as reseller, in Clinic Booking's AWS account. That means one campaign and at least one number per clinic.
This is a lean, not a finding.

**What settles it:** an AWS Support case. Suggested text:

> "We are a US software company. Using one AWS account and AWS End User Messaging SMS, we will send
> appointment-reminder texts on behalf of many independent healthcare clinics, each message carrying the
> clinic's name. Must we register each clinic as its own 10DLC brand (its legal name and EIN), with our
> company as reseller, and a campaign and number per clinic? Or may we register once under our own company?
> Which use case should we choose? Is toll-free verification an accepted alternative for this model?"

**2. Cost: fits easily, on the fees read.**

If each clinic is its own brand, each clinic costs $4.50 once (plus $41.50 if vetted), and $3 to $11 a
month (a $2 or $10 campaign plus a $1 number), plus per-message charges, which I did not read. That is a
small share of a $79 to $199 subscription. The unknowns are the per-message price, and whether a
low-volume campaign's throughput is enough for a five-therapist clinic. A twice-a-week reminder for every
active patient is perhaps 50 to 150 texts a day (my estimate, not read).

**3. Time: the bottleneck.**

AWS's own pages disagree. The overview says "up to 4 weeks" for the campaign; the campaign form page says
a manual review of "at least 4 to 6 weeks", triggered when the number is attached. Read together, the first
clinic's texting could be 5 to 8 weeks or more from the start of registration. If registration is per
clinic, **every new clinic waits weeks before its texts go out**. That is a sales and onboarding problem,
not just a launch problem.

**4. What a reminder may say.**

The exemption has a condition in its lead-in that the brief did not mention: the text must not be
"charged to the called person or counted against the called person's plan limits on minutes or texts".
Ordinary 10DLC texts are billed to the patient's plan like any other text (general knowledge). Many plans
are unlimited, but the product cannot know that. So the exemption may not be available at all for
ordinary 10DLC texts. This, plus *McLaughlin*, makes consent the footing to build on.

Each message type, on the text as written:

| # | Message | On the exemption's text | Footing to use |
| :--- | :--- | :--- | :--- |
| 1 | Confirmation when a visit is booked | **Fits.** "appointment and exam confirmations" is a listed purpose. It counts toward one a day and three a week. | Consent, staying inside the limits anyway |
| 2 | Reminder two days before, and another the morning of | **Content fits** ("reminders"). One a day is fine if they fall on different days. Two per visit breaks three a week for a twice-weekly patient (see 7). | Consent, but send one reminder per visit |
| 3 | "Reply C to confirm, X to cancel" | **Unclear but likely fits.** Confirming is a listed purpose. The text says nothing about reply options. Two problems: STOP must still be offered as the exemption's "exclusive" opt-out, and **"cancel" is one of the seven standard opt-out words** under (a)(10)(ii). A patient who replies "CANCEL" to call off a visit may have opted out of all texts. | Never use the word "cancel" as a keyword. Treat a "cancel" reply as an opt-out and alert the front desk. |
| 4 | The system's automatic answer to a reply | **Unclear.** The cap is on messages a provider "may initiate". A reply the patient prompted is arguably not initiated, but the rule does not say. An opt-out confirmation is expressly allowed by (a)(12) if sent within five minutes and free of marketing. | Keep answers to one short acknowledgment with no new content. Lawyer confirms whether they count. |
| 5 | A text with a link to the intake form | **Unclear, leaning outside.** Not a listed purpose. "hospital pre-registration instructions" names hospitals, and a PT clinic is not one. | Consent |
| 6 | "You missed your visit, reply to rebook" | **Outside, or at best unclear.** Not a listed purpose, and it could be read as a solicitation. Any mention of a no-show fee is "financial content" and plainly outside. | Consent. Off by default. No fee mention ever. |
| 7 | Twice a week for eight weeks, each visit with reminders | **Breaks the cap** at two reminders per visit: 4 a week, plus confirmations. One reminder per visit is 2 a week, which leaves room for one more message (a confirmation, an intake link or a missed-visit text) in that week. | Consent. Design to two or three a week. |

**5. Does consent make the limits moot?** On the text, yes, for the federal rule. (a)(1) does not apply to
a call "made with the prior express consent of the called party". The one-a-day and three-a-week caps, the
160-character limit and the list of purposes are conditions of the (a)(9) exemption only. With consent:

- **HIPAA still applies.** It belongs to `hipaa-compliance-expert`.
- **Carrier rules still apply.** The opt-in disclosures and HELP and STOP responses come from carriers, not
  the FCC.
- **The revocation rules in (a)(10) to (12) apply.**
- **State laws are unresearched.**
- **Advertising still needs written consent.** Anything that reads as marketing needs prior express
  written consent under (a)(2), unless the HIPAA "health care message" carve-out covers it. The reach of
  that carve-out is not researched.

Whether a patient giving their number to a clinic is itself consent is a long-standing FCC position
*(general knowledge, not read)*. After *McLaughlin*, a court need not follow it. Explicit consent on the
booking form is the safer footing.

**What the consent wording must cover** (from carrier requirements read on AWS and the FCC text; a lawyer
writes the final words):

- the clinic's name as the sender, sent through Clinic Booking;
- what the texts are: confirmations, reminders, intake-form links, replies to the patient's messages and,
  if used, missed-visit follow-ups;
- the number they go to;
- how often ("up to 3 texts a week");
- "Message and data rates may apply";
- how to stop: reply STOP (and that QUIT, END, REVOKE, OPT OUT, CANCEL and UNSUBSCRIBE also work), and
  HELP for help;
- that agreeing is not required to book (the patient can choose email);
- links to the terms and the privacy policy.

The product records, for each patient and number: when consent was given, on which form, the exact wording
shown, and how it was given.

**6. The court decision in two or three sentences.**

*McLaughlin* (2025) holds that in private lawsuits under the TCPA, district courts are not bound by the
FCC's interpretation of the statute. They decide what the law means for themselves, giving the FCC only
"appropriate respect". A patient suing a clinic over reminder texts could therefore argue that the FCC's
reading of the statute is wrong. Whether that reaches the healthcare exemption itself, which the FCC made
under a power Congress gave it rather than as an interpretation, is not answered in the pages I read.
That is a question for the lawyer.

## Decision

Under the rule set before looking:

- **Who registers: not settled by reading.** The lean is one brand per clinic with the company as
  reseller. An AWS Support case (text above) settles it. Confidence in the lean: moderate.
- **Cost: settled for the fees on AWS's price page (read 2026-12-12).** $4.50 one-time per brand, $41.50
  optional vetting, $2 or $10 a month per campaign, $1 a month per number. The $50 T-Mobile fee is
  postponed. Per-message prices were not read. The fees fit the price range.
- **Time: settled as read, with a conflict.** AWS's pages say both "up to 4 weeks" and "at least 4 to 6
  weeks" for the campaign step. Plan on 5 to 8 weeks or more per registration.
- **What a reminder may say: answered on the text, with three items unclear** (reply handling, automatic
  answers, intake links) and one outside the exemption (the missed-visit text). On the text, consent removes
  the exemption's limits. Because of *McLaughlin* and the "plan limits" condition, consent is the footing.
  A lawyer must confirm both.

**Recommended default for the mock-ups**

1. **Consent on the booking form.** A separate checkbox, not pre-ticked, with the wording above. Booking
   works without it; a patient who does not tick it gets email only. The screen is also the opt-in
   screenshot the carriers require, so design it to be submitted.
2. **Messages, designed to stay inside the exemption's limits even with consent** (no more than one a day
   and three a week per patient, 160 plain characters, no emoji):
   - **When the run of visits is booked:** one confirmation, with the intake link if forms are due.
   - **Each visit:** one reminder, the afternoon before, with reply options. No second morning-of reminder
     by default. Priya's complaint was that the reminder could not be replied to, not that there were too
     few.
   - **Missed visit:** off by default. A clinic may turn it on. It counts toward the weekly three and never
     mentions a fee.
   - **Answers to replies:** one short acknowledgment ("Thanks, you're confirmed"), nothing else.
3. **Reply keywords.**
   - C = confirm.
   - N = can't make it. This flags the visit to the front desk and sends a link to rebook or the clinic's
     phone number. Do not use X, which patients may not understand, and never the word "cancel".
   - STOP, QUIT, END, REVOKE, OPT OUT, CANCEL and UNSUBSCRIBE all stop every text from that clinic to that
     number, at once, not within ten days. Send one confirmation within five minutes, and alert the front
     desk ("patient replied CANCEL; they may have meant the visit").
   - HELP returns the clinic's name and phone number.
4. **Content: the clinic's name, its phone number, the day and time, a link or reply options, and the
   opt-out.** No reason for the visit, no diagnosis, no "eval", no billing, insurance, copay or fee. Links
   use the product's own domain and carry only a random token.

**Sample texts** (fictional clinic; 555-01xx numbers are reserved for fiction; characters counted by hand):

Reminder, the day before (137 characters):

```
Maple Street PT: visit Thu Mar 12, 4:30 PM. Reply C to confirm or N if you can't make it. Questions: 330-555-0142. Reply STOP to opt out.
```

Booking confirmation with intake link (141 characters):

```
Maple Street PT: your visit is booked for Mon Mar 9, 8:00 AM. Forms: maplestpt.example/f/7Kq2 Questions: 330-555-0142. Reply STOP to opt out.
```

Before these ship I review them again, and the lawyer confirms the consent wording.

## What it changes

**PRD items** (for `product-manager` to change; I have not edited the PRD):

- **Open question 9 (reminders):** a recommended default now exists, described above. Priya still decides
  the timing, and whether there is any morning-of reminder.
- **Open question 10 (who sends):** narrowed. Messages must carry the clinic's name. Registration is
  probably per clinic, pending the AWS Support case.
- **REMIND-01:** needs acceptance criteria for consent capture and record-keeping, the frequency caps, the
  seven opt-out words with immediate effect, HELP, the front-desk alert, and email as the fallback.
- **Section 7:** should mention the "plan limits" condition and *McLaughlin*.
- **Assumption 5:** the texting part costs little in money and a lot in time.
- **The domain brief:** its court-rulings row can now name the case; the "could not confirm" items 4 and 5
  are partly answered. That is for whoever keeps the brief to change.

**What must start early:**

1. File the AWS Support case now. It is free, and it is not a registration.
2. Before registering, the company needs a public website, terms, a privacy policy, the consent screen
   mock-up and real sample messages.
3. Registering anything costs money and needs Priya's explicit yes.
4. Onboarding must plan for a new clinic to run on email reminders for its first weeks if registration is
   per clinic, and the sales pitch must not promise texts on day one.
5. Not yet researched: whether toll-free verification is faster for this model. Ask in the same support
   case.

**Unknown still:** AWS's answer on who registers; the per-message price; low-volume throughput; whether
toll-free is a better route; the rest of the *McLaughlin* opinion; state texting laws (Florida, Oklahoma,
Washington, Ohio and others, not researched); how far the (a)(2) health-care carve-out reaches.

**Question for a lawyer** (worded to send as it is; add it to `research/legal-questions.md` when that file
is created):

> We are a software company that will send appointment texts to patients' mobile phones on behalf of small
> outpatient physical therapy clinics, in each clinic's name, from 10DLC numbers billed to the patient's
> plan like any text. We plan to collect each patient's express consent on the online booking form (draft
> wording attached), to limit texts to one a day and three a week, and to treat "stop", "quit", "end",
> "revoke", "opt out", "cancel" and "unsubscribe" as immediate opt-outs. Under 47 CFR 64.1200 as amended
> effective 2026-11-25, and in light of *McLaughlin Chiropractic Associates v. McKesson Corp.* (2025):
>
> (a) Is that consent sufficient for appointment confirmations, day-before reminders, intake-form links
> and "you missed your visit, reply to rebook" texts, and does the draft wording need changes?
>
> (b) May we also rely on the healthcare exemption in 64.1200(a)(9)(iv) for patients who give no consent,
> given the condition that the text not be "counted against the called person's plan limits"?
>
> (c) Do automatic answers to a patient's reply (such as "Thanks, you're confirmed") count toward the
> exemption's one-a-day and three-a-week limits?
>
> (d) As between our company and each clinic, who is the "caller" or "sender" responsible for compliance,
> and what should our terms with clinics say about consent records and liability for texts?
>
> (e) Which state texting laws should we check first for clinics in Ohio and the first states we sell into?
