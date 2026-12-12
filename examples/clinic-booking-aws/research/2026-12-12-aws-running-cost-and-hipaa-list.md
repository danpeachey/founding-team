# What would the provisional stack cost to run on AWS each month at 1, 10 and 50 clinics, text messages included, and is every service in it on AWS's HIPAA Eligible Services Reference?

**Date:** 2026-12-12 **Status:** Done (desk research) **Feeds:** PRD open question 2 (the price) and
section 9 assumption 5; PRD open question 19 (the provisional stack); the order of the first roadmap.
**Written by:** `aws-architect`. Nothing was created on AWS and no AWS command was run.

## In plain words

- On the assumptions below (3 therapists, about 650 visits a month, 3 texts a visit), running the
  provisional stack costs roughly **$75 a month with 1 clinic, $390 with 10 and $1,720 with 50**. That is
  **about $39 per clinic at 10 clinics and $34 at 50**, which is 43% to 49% of Jane's $79 plan. Under the
  rule set beforehand that is **"a problem"**.
- Almost all of it is **text messages: about $31 per clinic per month**, 1.2 cents per text. The AWS
  machinery itself is small: about $16 a month with no clinics and under $3 per extra clinic.
- The fix is in the product, not the servers: fewer texts per visit. Sending one reminder per visit,
  with one confirmation per run of visits, brings the total to about $20 per clinic at 10 clinics and
  $15.50 at 50 (26% and 20% of $79: "tight"). Three
  texts per visit may also break the federal texting rules, which that fix would deal with too.
- Every service is on AWS's HIPAA list except two: the scheduler (EventBridge Scheduler) and the website
  hosting (Amplify). Both have easy replacements that are on the list. Credits will hide all of this until
  they run out.

## Question

**The question:** what would the provisional stack cost to run on AWS each month at 1, 10 and 50 clinics,
text messages included, and is every service in it on AWS's HIPAA Eligible Services Reference?

**The decision it feeds:** whether a subscription near what competitors charge can carry the running cost
(PRD open question 2, assumption 5); whether the provisional stack needs changing before the first plan
(open question 19); what the roadmap must put first.

**The rule, set before looking (by the main session, 2026-12-12):**

- *Cost.* Compare the estimated running cost per clinic per month (AWS plus texts; no people, no one-off
  fees) with $79 a month, the price of Jane's Practice plan, which includes unlimited text reminders
  (read 2026-12-06, `research/2026-12-06-domain-brief.md`). Under 20% of $79 ($15.80) at both 10 and 50
  clinics = "the price can carry it"; over 40% ($31.60) = "a problem"; in between = "tight". 1 clinic is
  reported separately. Show the fixed floor and the per-clinic variable cost separately, and name the
  largest line item.
- *HIPAA list.* For each service: *on the list as read today* / *not on the list* / *unclear from the
  list's wording*, quoting the entry. A service not clearly on the list gets a named alternative that is.

## What was tried

Desk research only, 2026-12-12. Region for prices: **US East (N. Virginia), us-east-1**, because most AWS
pages give their worked examples there. Whether US East (Ohio) prices are identical was not checked.

**How pages were read, and what the labels mean.** A shell download of the pages (to quote the raw HTML)
was not permitted in this session, so every AWS page was opened with the web-fetch tool, which hands back
the page's text through a summarizing model; I asked it each time for verbatim quotes and exact figures.
Labels used below:

- *(read)*: AWS's own page was fetched on 2026-12-12 and the tool quoted the figure from it. Where the
  figure came only from a worked example on the page, not a rate table, it says *(read, example)*. A raw
  download should confirm the figures marked as load-bearing before the first plan relies on them.
- *(excerpt)*: from a summary or a search result. None was needed today.
- *(general knowledge)*: not checked today. Used only where no AWS page gave the figure, and kept to small
  items.

No web searches were used; AWS pages were fetched directly. The AWS pricing calculator was not used (it is
a script-driven page the fetch tool cannot operate); the arithmetic is by hand and shown below.

Pages fetched, all on 2026-12-12:

| Page | URL |
| :--- | :--- |
| HIPAA Eligible Services Reference | https://aws.amazon.com/compliance/hipaa-eligible-services-reference/ |
| End User Messaging pricing | https://aws.amazon.com/end-user-messaging/pricing/ |
| SMS price file linked from that page | https://d1.awsstatic.com/onedam/marketing-channels/website/aws/en_US/business-applications/approved/documents/End-User-Messaging-SMS-Prices.ebc340b4d416d90832dd59629c4792b0deb6f8bc.csv |
| End User Messaging FAQs | https://aws.amazon.com/end-user-messaging/faqs/ |
| Aurora pricing | https://aws.amazon.com/rds/aurora/pricing/ |
| Aurora user guide, auto-pause | https://docs.aws.amazon.com/AmazonRDS/latest/AuroraUserGuide/aurora-serverless-v2-auto-pause.html |
| Lambda pricing | https://aws.amazon.com/lambda/pricing/ |
| API Gateway pricing | https://aws.amazon.com/api-gateway/pricing/ |
| Cognito pricing | https://aws.amazon.com/cognito/pricing/ |
| EventBridge pricing | https://aws.amazon.com/eventbridge/pricing/ |
| SES pricing | https://aws.amazon.com/ses/pricing/ |
| S3 pricing | https://aws.amazon.com/s3/pricing/ |
| Secrets Manager pricing | https://aws.amazon.com/secrets-manager/pricing/ |
| KMS pricing | https://aws.amazon.com/kms/pricing/ |
| CloudWatch pricing | https://aws.amazon.com/cloudwatch/pricing/ (first 100,000 of 156,486 characters only) |
| CloudFront pricing | https://aws.amazon.com/cloudfront/pricing/ |
| WAF pricing | https://aws.amazon.com/waf/pricing/ |
| VPC pricing | https://aws.amazon.com/vpc/pricing/ |

### Workload assumptions (labeled assumptions; nobody has checked them; Priya can correct them)

| | Low case | **Base case** | High case |
| :--- | ---: | ---: | ---: |
| Therapists per clinic | 1 | **3** | 5 |
| Visits per therapist per week | 50 | **50** | 50 |
| Visits per clinic per month (x 52 / 12) | 217 | **650** | 1,083 |
| Texts sent per visit | 1 (a reminder) | **3** (2 reminders + 1 confirmation) | 3 |
| New patients a month (one intake text and one insurance-card photo each) | 10 | **30** | 50 |
| Replies (inbound texts) | half of reminders | **half of reminders** | half of reminders |
| Message length | one 160-character segment | **one segment** | one segment |

Assumed, not from Priya: one text = one 160-character segment of plain characters (the FCC healthcare
exemption caps reminders at 160 characters anyway; a single curly quote or emoji switches a text to a
70-character encoding and can triple its cost). Usage of the website and database below is my estimate.

## What was found

### Observed: the HIPAA list

The page said **"Last Updated: December 9, 2026"** *(read)*. It has changed since set-up, when it said
November 16, 2026. I did not compare the two versions line by line.

| Service in the stack | Holds or passes patient information? | List entry, as quoted today | Result |
| :--- | :--- | :--- | :--- |
| AWS Lambda (back end; and the website's server side) | Yes | "AWS Lambda" | **On the list** |
| Amazon API Gateway | Yes (requests pass through) | "Amazon API Gateway" | **On the list** |
| Amazon Aurora PostgreSQL, serverless | Yes (the main store) | "Amazon Aurora"; also "Amazon Relational Database Service (Amazon RDS) [SQL Server, MySQL, Oracle, PostgreSQL, Db2 and MariaDB engines only]" | **On the list** |
| RDS Data API (recommended below as the way Lambda reaches Aurora) | Yes | No separate entry; it is a feature of Aurora/RDS | **Unclear from the list's wording.** Alternative on the list: Lambda inside the private network talking to Aurora directly (costs a network gateway or endpoints, below). Ask AWS. |
| Amazon S3 (intake files, insurance-card photos, website files) | Yes | "Amazon Simple Storage Service (S3)" | **On the list** |
| Amazon Cognito (staff sign-in; maybe patients) | Yes (names, emails, phone numbers) | "Amazon Cognito" | **On the list** |
| AWS End User Messaging SMS | Yes (phone numbers; the fact that a person has a visit at a clinic) | "Amazon Pinpoint and End User Messaging (formerly Amazon Pinpoint) [excluding Voice Message capabilities and WhatsApp Channel]" | **On the list** (texts only; no voice, no WhatsApp) |
| Amazon SES | Yes (email addresses, visit times) | "Amazon Simple Email Service (Amazon SES)" | **On the list** |
| Amazon EventBridge Scheduler | Would if a schedule carried patient details | Only "Amazon EventBridge [formerly Amazon Cloudwatch Events]". The word "Scheduler" does not appear. | **Unclear from the list's wording.** Alternative on the list: a scheduled **EventBridge rule** (the old CloudWatch Events cron, which the entry names) that runs a Lambda every few minutes to send whatever is due from the database. Or keep Scheduler but let each schedule carry only an opaque ID (needs `hipaa-compliance-expert`'s view on whether an ID plus a fire time is patient information). |
| AWS Secrets Manager | No patient data; holds the database secret | "AWS Secrets Manager" | **On the list** |
| AWS KMS | Encryption keys only | "AWS Key Management Service (KMS)" | **On the list** |
| Amazon CloudWatch and CloudWatch Logs | Should not, but logs often leak it | "Amazon CloudWatch"; "Amazon CloudWatch Logs" | **On the list** |
| AWS CloudTrail | No (audit trail of account actions) | "AWS CloudTrail" | **On the list** |
| Amazon CloudFront (in front of the website and API) | Yes (traffic passes through) | "Amazon CloudFront [excludes content delivery through Amazon CloudFront Embedded Point of Presences]" | **On the list**, excluding embedded points of presence (not something this product would use). Whether the new *flat-rate plans* (which bundle WAF and S3 storage) are covered the same way was not stated; confirm. |
| AWS WAF | Inspects requests | "AWS Web Application Firewall (WAF)" | **On the list** |
| Website hosting on AWS Amplify (Amplify Hosting / "Gen 3") | Yes, if it renders pages with patient data | "AWS Amplify Console" only | **Unclear from the list's wording.** Alternative on the list: serve the Next.js site from **CloudFront + S3 + Lambda** (static files in S3, server-rendered pages in Lambda). Lambda's newer "Web Functions" mode would fit, but whether that mode is covered by the plain "AWS Lambda" entry should be confirmed with AWS too. |
| Elastic Load Balancing, Amazon ECS, AWS Fargate (the container alternative) | Yes if used | "Elastic Load Balancing"; "Amazon Elastic Container Service (ECS)"; "AWS Fargate [ECS and EKS engines only]" | **On the list** |
| AWS Budgets (cost alarms) | No | Not present | Not on the list; fine, it never sees patient data |

### Observed: prices (us-east-1 where the page says so; all read 2026-12-12)

| Item | Price | Label |
| :--- | :--- | :--- |
| **US SMS, 10DLC, per message** | $0.00774 base + **$0.00421 carrier fee = $0.01195** | *(read)* SMS price file: "US,United States,All Networks,10DLC,0.00774" and "…,10DLC carrier fee,0.00421". Toll-free and short code are the same base. |
| US SMS, inbound (replies) | **Not found.** The price file has no inbound row; the FAQ does not mention inbound charges. Estimated here at the outbound rate, $0.01195, as an upper bound. | *(general knowledge / estimate)* |
| US MMS outbound | $0.02 + $0.01 carrier fee | *(read)* |
| 10DLC phone number | $1 a month | *(read)* |
| 10DLC campaign | $10 a month (regular); $2 a month (low-volume) | *(read)* |
| 10DLC one-off fees | company registration $4.50; authentication and verification $12.50; vetting $41.50; campaign registration $50 "postponed until further notice" | *(read)* (one-off, excluded from the rule) |
| Toll-free number | $2 a month | *(read)* |
| Aurora Serverless v2, Aurora Standard | **$0.12 per ACU-hour**; storage $0.10 per GB-month; I/O $0.20 per million | *(read, example)* for the ACU rate; storage and I/O *(read)* |
| Aurora backup | "not charged for the backup storage of up to 100% of the size of your database cluster" | *(read)* |
| Aurora pause | "You aren't charged for instance capacity while an instance is in the paused state"; "AWS still charges for Aurora storage" | *(read)* user guide |
| RDS Data API | $0.35 per million requests (a second example shows $0.20); 1 million free a month for the first year | *(read, example)*; the two figures disagree |
| Lambda (event functions, x86) | $0.20 per million requests; $0.0000166667 per GB-second; free tier 1M requests and 400,000 GB-s a month (whether permanent not stated) | *(read)* |
| Lambda Web Functions (Arm) | $0.30 per million requests; $0.0000036667 per GB-s; $0.0000276944 per vCPU-second | *(read, example)* |
| API Gateway HTTP API | $1.00 per million (first tier); 1M free for 12 months, new customers only | *(read, example)* |
| Cognito Essentials | 10,000 monthly active users free, "does not automatically expire"; then $0.015 per user | *(read)* |
| EventBridge Scheduler | 14,000,000 invocations a month free; then $1.00 per million | *(read)* |
| SES | $0.10 per 1,000 emails; $0.12 per GB of attachments | *(read)* |
| S3 Standard storage | **Not found** (table did not render). ~$0.023 per GB-month used here. GET $0.0004 per 1,000 *(read, example)*. 100 GB a month data out free *(read)*. | *(general knowledge)* for storage |
| Secrets Manager | $0.40 per secret a month; $0.05 per 10,000 calls | *(read, example)* |
| KMS | $1 a month per customer managed key; 20,000 requests a month free; $0.03 per 10,000 *(read, example)*; AWS managed keys have no monthly fee | *(read)* |
| CloudWatch | free tier 5 GB logs, 10 custom metrics, 10 alarm metrics; logs $0.50 per GB ingested; $0.30 per metric; $0.10 per alarm | *(read, example)*; the page says prices vary by region |
| CloudFront flat-rate plans | Free $0 (1M requests, 100 GB, WAF with 5 rules); Pro $15 (10M requests, 50 TB, 25 rules); Business $200. "No overage charges." | *(read)* |
| AWS WAF pay-as-you-go | $5 per web ACL and $1 per rule a month, $0.60 per million requests; the per-ACL and per-rule charges "are removed for usage starting February 1, 2027" | *(read)* |
| NAT gateway | $0.045 an hour and $0.045 per GB (page's example is US East (Ohio); N. Virginia not shown) | *(read, example)* |
| Public IPv4 address | $0.005 an hour | *(read)* |
| Route 53 hosted zone and domain | ~$0.50 a month and ~$15 a year | *(general knowledge)* |

### Observed: Aurora auto-pause (the user guide, read 2026-12-12)

- Set minimum capacity to 0 ACU and the instance pauses after 5 minutes to 1 day with no connections.
- "the typical time to resume might be approximately 15 seconds"; after more than 24 hours paused, "the
  resume time can be 30 seconds or longer". The section on designing for the pause says: "Use this feature
  with applications that can tolerate an interval of approximately 15 seconds while establishing a
  connection", and to retry connections.
- An RDS Proxy "maintains an open connection", so a cluster with a proxy never pauses. Requests through
  the RDS Data API wake it and then proceed.
- After waking for maintenance, Aurora waits "at least 20 minutes before pausing that instance again".
- The pricing page contradicts itself on the minimum (its example says "the minimum database capacity you
  can set is 0.5 ACUs"; its table says "0 ACU"). The user guide, which is more specific, says 0.

### The arithmetic

**Texts per clinic per month** (price $0.01195 a segment, outbound; inbound estimated at the same):

- Base: outbound 650 x 3 + 30 intake = 1,980; x $0.01195 = **$23.66**. Inbound 650 x 2 reminders x 0.5 =
  650; x $0.01195 = **$7.77**. Texts total **$31.43**.
- Low: outbound 217 + 10 = 227 = $2.71; inbound 108 = $1.29. Total **$4.00**.
- High: outbound 1,083 x 3 + 50 = 3,299 = $39.42; inbound 1,083 = $12.94. Total **$52.37**.
- Lean design (base clinic, one reminder per visit, one confirmation per run of about 12 visits, intake):
  outbound 650 + 54 + 30 = 734 = $8.77; inbound 325 = $3.88. Total **$12.65**.

**Database (Aurora Serverless v2, Standard, $0.12 per ACU-hour):**

- Always on at the smallest nonzero setting: 0.5 ACU x 730 hours x $0.12 = **$43.80 a month**.
- Auto-pause, no clinics: compute about $0 plus storage of about 1 GB ($0.10) and occasional maintenance
  wake-ups (20 minutes or more each): call it **$1**.
- Auto-pause with clinics. Front desks have it open all day, across up to four US time zones, and patients
  fill in forms in the evening. My estimate (not measured): 1 clinic awake about 300 hours a month at an
  average 0.75 ACU = 225 ACU-hours = **$27.00**; 10 clinics about 600 hours at 0.75 = 450 = **$54.00**;
  50 clinics effectively always awake at about 1 ACU = 730 = **$87.60**. So auto-pause lowers the floor
  but stops saving money as soon as there is a real clinic using it.
- Storage and I/O: $1, $2 and $5 at 1, 10 and 50 clinics (a few GB; tens of millions of I/Os at most).

**Everything else, per clinic (my usage estimates):** about 60,000 API requests a month at 512 MB and
0.2 s (Lambda 6,000 GB-s = $0.10, requests $0.01; API Gateway $0.06; Data API $0.02); about 700 emails
($0.07); about 100 MB of new files ($0.05 a month, rising slowly); Cognito $0 (50 clinics x ~10 staff plus
~100 active patients each is about 5,500 users, under the 10,000 free); Scheduler $0 (about 2,000
schedules a clinic is far under 14 million free). Together **about $0.30 to $0.40 per clinic**.

**Monthly totals, base case** (single company-wide texting registration; auto-pause on; CloudFront
flat-rate plan with WAF included; free tiers ignored except the two stated as permanent):

| Line item | 0 clinics (floor) | 1 clinic | 10 clinics | 50 clinics |
| :--- | ---: | ---: | ---: | ---: |
| **Texts (SMS out and in)** | 0 | 31.43 | 314.30 | **1,571.50** |
| Aurora compute | ~0 | 27.00 | 54.00 | 87.60 |
| Aurora storage and I/O | 1.00 | 1.00 | 2.00 | 5.00 |
| 10DLC number + campaign | 11.00 | 11.00 | 11.00 | 11.00 |
| KMS (2 keys + requests) | 2.00 | 2.00 | 2.50 | 3.00 |
| Secrets Manager (3 secrets) | 1.20 | 1.20 | 1.20 | 1.20 |
| Lambda + API Gateway + Data API | 0 | 0.20 | 2.00 | 10.00 |
| CloudFront + WAF | 0 | 0 (Free plan) | 0 (Free plan) | 15.00 (Pro plan) |
| CloudWatch | 0 | 0 | 1.00 | 5.00 |
| S3 | 0 | 0.05 | 0.50 | 2.50 |
| SES | 0 | 0.07 | 0.70 | 3.50 |
| Route 53 *(general knowledge)* | 1.00 | 1.00 | 1.00 | 1.00 |
| **Total a month** | **~$16** | **~$75** | **~$390** | **~$1,716** |
| **Per clinic** | | $75 | **$39.0** | **$34.3** |
| **Share of $79** | | 95% | **49%** | **43%** |

**Fixed floor and variable cost.** Floor with no clinics: **about $16 a month** with auto-pause, or
**about $60** with the database always on ($16 - $1 + $43.80 + storage). Variable cost: **about $32 per
clinic a month** in the base case ($31.43 texts + ~$0.40 AWS), plus the database's growth from $0 to
about $88 as clinics arrive (about $1.75 a clinic at 50).

**Range (same arithmetic, swapping only the texts line):**

| Case | Per clinic at 10 | Share of $79 | Per clinic at 50 | Share of $79 |
| :--- | ---: | ---: | ---: | ---: |
| Low (1 therapist, 1 text a visit) | $11.6 | 15% | $6.9 | 9% |
| **Base** | **$39.0** | **49%** | **$34.3** | **43%** |
| High (5 therapists, 3 texts a visit) | $60.0 | 76% | $55.3 | 70% |
| Base clinic, lean texting | $20.2 | 26% | $15.5 | 20% |
| Base, but each clinic registers its own 10DLC campaign and number (+$11 a clinic) | $48.9 | 62% | $45.1 | 57% |

### What it means (concluded, separate from the observations above)

1. **Texts are the cost.** At 50 clinics they are 92% of the bill. The cloud machinery is a rounding error
   by comparison; changing Lambda for containers or Aurora for something else would not move the answer.
2. **The base texting pattern probably breaks the FCC healthcare exemption.** As read in the domain brief,
   the exemption allows "one message a day and at most three a week per patient". A patient on the usual
   twice-a-week plan of care with 2 reminders and 1 confirmation per visit would get up to six texts a week.
   So the base case is likely not allowed without the patient's separate consent, and the lean pattern
   (one reminder per visit) is both cheaper and inside the limit. This is for `legal-privacy-advisor`.
3. **Who registers for texting changes the per-clinic cost by $11 a month** (and one-off fees of about
   $59 per clinic, rising to $109 if the postponed campaign fee comes back). Open question 10 matters to
   the price, not only to the paperwork.
4. **Auto-pause lowers the floor from about $60 to about $16, but only before there are clinics.** It
   also adds 15 to 30 seconds to the first request after a quiet spell, which a patient opening a booking
   link at 7 a.m. will see, and which the reminder sender must tolerate with a longer timeout and retries.
   With paying clinics the database is awake most of the day anyway.
5. **The comparison with $79 is conservative.** Jane's $79 covers one full-time practitioner, "with a
   charge for each one added"; a three-therapist clinic pays Jane more than $79 (how much was not read).
   Per therapist, the base running cost is about $11 to $13 a month.
6. **A hidden fixed cost to avoid:** a Lambda placed inside the private network to reach Aurora needs a
   NAT gateway (about $0.045 an hour, roughly $33 a month, from the Ohio example) or per-service private
   endpoints to reach SMS, SES and the rest. The RDS Data API avoids both, at $0.35 per million requests,
   but its place on the HIPAA list is unclear (above).

### Not priced

- AWS Support plans (none read; a paid plan would add a fixed monthly fee).
- A second environment for testing or staging (roughly doubles the floor if always on; less with
  auto-pause and no texting).
- Data transfer beyond the free 100 GB a month and CloudFront pay-as-you-go rates (not on the page read).
- A second database instance for faster failover (doubles Aurora compute while awake).
- CloudTrail data events, GuardDuty or other security tooling `security-engineer` may ask for.
- MMS (if a confirmation ever carries a picture: $0.03 each).
- Taxes, the one-off 10DLC fees, and any AI intake summary (Bedrock).
- Free tiers and the AWS credits, deliberately ignored so the figures describe the day the credits end.

## Decision

**Cost, under the rule:** at 10 clinics $39.0 per clinic (49% of $79) and at 50 clinics $34.3 (43%).
Both are over 40%: **"a problem"** for the base assumptions. The low case is "can carry it" (15% and 9%);
the high case is far over (76% and 70%). **1 clinic** costs about $75 a month, nearly all of $79, because
fixed costs and an awake database dominate; that is expected and is what the credits are for.

**The largest single line item is text messages** ($1,571.50 of $1,716 at 50 clinics).

**Confidence:** medium. The text price per message, the 10DLC fees and the Aurora rate were read on AWS's
own pages (through the fetch tool, not a raw download). The inbound text price was not found and is an
upper-bound estimate (it is $7.77 of the base $31.43). Database hours and request counts are my estimates,
not measurements. The verdict does not depend on them: texts alone are $31.43, already 40% of $79.

**HIPAA list:** on the list today (2026-12-09 version): Lambda, API Gateway, Aurora, S3, Cognito, End
User Messaging (texts only), SES, Secrets Manager, KMS, CloudWatch and its Logs, CloudTrail, CloudFront,
WAF, and the container alternative (ECS, Fargate, Elastic Load Balancing). **Unclear:** EventBridge
Scheduler, Amplify Hosting, and the RDS Data API.

**Recommendations for the first plan** (recommendations, not decisions):

1. **Design reminders around the text budget and the FCC limit:** one reminder per visit, one
   confirmation per run of visits, replies allowed. Target under $15 per clinic in texts. Put the number
   of texts per visit in front of Priya as a product decision with its price.
2. **Replace EventBridge Scheduler with a scheduled EventBridge rule** that runs a sender Lambda every few
   minutes during sending hours (for example 7 a.m. to 8 p.m. Eastern to Pacific) and sends what is due
   from the database, marking each reminder sent in the same transaction to send exactly once. Only on-list
   services touch patient information. Trade-off: the database is woken by the sender during those hours,
   which it would be anyway once front desks are in. Revisit if AWS confirms Scheduler is covered.
3. **Host the Next.js site on CloudFront + S3 + Lambda, not Amplify,** until AWS confirms in writing
   that Amplify Hosting is the listed "Amplify Console".
4. **Keep Aurora Serverless v2 with auto-pause on until the first clinic goes live, then decide** with a
   measured wake-up time. Revisit trigger: when the database is awake more than about 360 hours a month
   (half the time), auto-pause saves less than $22 a month and costs every first visitor 15 to 30
   seconds; set the minimum to 0.5 ACU then. No RDS Proxy (it stops the pause).
5. **Reach Aurora through the RDS Data API if AWS confirms it is covered;** otherwise put Lambda in the
   private network and budget about $33 a month for a NAT gateway or price the private endpoints.
6. **No change to the core choices** (Lambda, Aurora PostgreSQL, S3, Cognito, End User Messaging, SES).
   The container alternative would cost more at this size, not less, and would not touch the text cost.

```mermaid
flowchart LR
  P[Patient phone] --> CF[CloudFront + WAF<br/>Free or $15 plan]
  D[Front desk browser] --> CF
  CF --> S3W[S3: site files]
  CF --> LW[Lambda: Next.js pages]
  CF --> API[API Gateway HTTP<br/>$1 per million]
  API --> LA[Lambda: back end]
  LW --> DB[(Aurora PostgreSQL<br/>Serverless v2<br/>$0.12 per ACU-hour)]
  LA --> DB
  LA --> S3F[S3: intake files, card photos]
  R[EventBridge rule<br/>every few minutes] --> LS[Lambda: reminder sender]
  LS --> DB
  LS --> SMS[End User Messaging SMS<br/>$0.01195 per text<br/>largest cost]
  LS --> SES[SES email<br/>$0.10 per 1,000]
  D --> COG[Cognito staff sign-in]
```

**Local stand-ins** (for `devops-engineer`, when the first plan is written): PostgreSQL in a container for
Aurora (does not reproduce the 15 to 30 second resume; add a configurable start-up delay to test it);
MinIO or a fake behind the project's storage interface for S3; a fake SMS and email sender behind the
project's own messaging interface that writes to a local log and has no network path to any carrier (it
must never be able to reach a real phone; it does not reproduce carrier delays, opt-out handling or
segment counting, which should be counted in the fake and asserted in tests); a local timer calling the
sender for the EventBridge rule; a local token issuer for Cognito (does not reproduce Cognito's hosted
sign-in pages).

## What it changes

- **PRD open question 2 (price) and assumption 5:** a price near $79 carries the AWS cost easily but
  carries the base texting pattern only at 43% to 49% of the price. The price question and the reminder
  design (open question 9) are the same question; answer them together. Per-therapist pricing would track
  the cost better than a flat price, because texts grow with visits.
- **PRD open question 9 (reminders):** now has a cost per text ($0.012) and a likely legal ceiling
  (three a week per patient under the exemption). Ask `legal-privacy-advisor` whether the exemption's
  limits apply as read, and Priya how many texts a visit she wants.
- **PRD open question 10 (who registers):** worth $11 per clinic a month plus about $59 one-off each.
  Ask `legal-privacy-advisor` and confirm with AWS.
- **PRD open question 19 (stack):** keep the core; replace EventBridge Scheduler and Amplify as above;
  decide how Lambda reaches Aurora.
- **PRD open question 21 (credits):** the credits hide every figure here until they run out. Set AWS
  Budgets alerts (free) at the levels above from day one so the real run-rate is visible.
- **Roadmap, first items:** (1) accept the AWS Business Associate Addendum; (2) start 10DLC registration
  as soon as the company exists, since the AWS guide gives up to about six weeks end to end (1 to 2 + 1 to
  2 business days, up to 4 weeks for the campaign, up to 10 days for the number), so it must start at
  least six weeks before the first clinic needs a text; (3) settle who registers (question 10) before
  starting it.
- **Questions to send to AWS, worded to send as they are:** "Is Amazon EventBridge Scheduler covered by
  the 'Amazon EventBridge' entry of the HIPAA Eligible Services Reference?" "Is the RDS Data API for
  Aurora PostgreSQL covered by the 'Amazon Aurora' entry?" "Is AWS Amplify Hosting the service listed as
  'AWS Amplify Console', and are Amplify's bundled database and sign-in covered?" "Are CloudFront
  flat-rate pricing plans covered by the 'Amazon CloudFront' entry?" "Are inbound SMS messages to a US
  10DLC number charged, and at what rate?"
- **Follow-ups for this team:** confirm the load-bearing figures (10DLC price file, Aurora ACU rate) with
  a raw download when the shell is allowed to fetch; `hipaa-compliance-expert` on whether a schedule
  carrying only an ID and a fire time holds patient information; `finance-advisor` to fold these figures
  into the price model; an experiment measuring Aurora's real resume time from a Lambda before the first
  plan commits to auto-pause.
