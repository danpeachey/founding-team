# What this example used

This page is not something the plugin writes. It was added afterwards, from Claude Code's own records of
the two runs that produced this folder, so you can see how much Claude usage a project like this takes.

**In short:** the set-up took about 20 minutes and the kickoff about 72. Together they would have cost
about **$32.50** at Anthropic's published API prices. Seven tenths of that was the main Claude Code
session, not the team.

## How to read the numbers

- A **token** is the unit Claude usage is counted in, roughly three quarters of a word.
- **Output** is what Claude wrote, including its thinking. It is the expensive kind.
- **Cache reads** are Claude re-reading the conversation so far on each step. There are a great many of
  them and they are charged at a small fraction of the normal price.
- **Cache writes** are new material being stored so that it can be re-read cheaply.
- **Cost** is worked out from the token counts at the API prices on 13 December 2026. If you use Claude
  Code on a subscription you are not billed this amount; the same usage counts against your plan's limits
  instead. Fees for web searches are not included.

| Model | Input | Output | Cache read | Cache write (5 min / 1 hour) |
| :--- | ---: | ---: | ---: | ---: |
| Claude Fable 5.2 | $8 | $40 | $0.20 | $10 / $16 |
| Claude Sonnet 5.5 | $2 | $10 | $0.10 | $2.50 / $4 |

Prices are per million tokens.

## How it was run

| | Model | Effort |
| :--- | :--- | :--- |
| Main session (set-up and kickoff) | Claude Fable 5.2 | high |
| Every team member | Claude Sonnet 5.5 | medium |

This founder said "lower cost" when shown the proposal, so the whole team is on the faster model. Nothing
in the agent files sets an effort level; medium is what Claude Code gave them. Set-up ran on Claude Code
2.1.337 on 6 December 2026, the kickoff on 2.1.346 on 12 December.

## The totals

| Step | Time | Calls to Claude | Cache writes | Cache reads | Output | Cost |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| Set-up (`/founding-team:assemble`) | 20 min | 56 | 297,406 | 10,359,382 | 118,382 | $9.78 |
| Kickoff (`/founding-team:kickoff`) | 72 min | 267 | 2,006,022 | 18,491,338 | 652,314 | $22.72 |
| **Both** | **92 min** | **323** | **2,303,428** | **28,850,720** | **770,696** | **$32.50** |

Input that was neither read from nor written to the cache came to 654 tokens in all, which is nothing.

## Set-up

One session did everything: read the templates, researched the industry (8 web searches in this run),
wrote the proposal, then wrote 11 agents, two skills and the scaffolding. No team exists yet at this
point, so all of it ran on the main model.

Two things about this run differ from yours. The founder's answers were supplied up front instead of
across an interview, and the run finished by writing notes for the author on where the instructions were
unclear. The first makes it a little cheaper than a real run and the second a little dearer.

Three earlier test runs of the same step, on an earlier draft of the plugin, came to $6.70, $7.82 and
$8.61. Expect the set-up to land somewhere between $7 and $11.

## Kickoff

| Who | Runs | Calls | Cache writes | Cache reads | Output | Cost |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| Main session (Fable 5.2, high) | 1 | 42 | 310,874 | 7,497,841 | 132,737 | $11.78 |
| Team on Sonnet 5.5 (medium) | 25 | 213 | 1,531,608 | 10,581,691 | 487,460 | $9.76 |
| Two page-fetching helpers on Haiku 5.5, used to check quotations | 2 | 4 | 111,257 | 11,525 | 26,414 | $0.03 |
| A one-minute second run of the command later that day, which removed two empty headings | 1 | 8 | 52,283 | 400,281 | 5,703 | $1.14 |
| **Total** | | **267** | **2,006,022** | **18,491,338** | **652,314** | **$22.72** |

The rows add up to a cent less than the total because each is rounded.

### By stage

The main session's share is split by the time of day each stage started, so treat these as approximate.

| Stage | Time | Team runs | Main session | Team | Stage cost |
| :--- | ---: | ---: | ---: | ---: | ---: |
| 1. First research (four questions, then the requirements updated) | 13 min | 7 | $3.35 | $2.40 | $5.75 |
| 2. Mock-ups (four journeys, three reviews, two rounds of fixes and two re-checks) | 49 min | 11 | $5.94 | $6.03 | $11.97 |
| 3. Roadmap (six specialists consulted) | 10 min | 9 | $2.50 | $1.36 | $3.86 |

The mock-ups are more than half of the kickoff.

The times include the founder's replies, which here came within a minute because another Claude session
was playing the founder. With a person reading and clicking through mock-ups, allow longer.

### By team member

| Team member | Model | Runs | Output | Cost |
| :--- | :--- | ---: | ---: | ---: |
| `ui-ux-designer` | Sonnet 5.5 | 4 | 188,901 | $3.51 |
| `product-manager` | Sonnet 5.5 | 8 | 117,867 | $2.38 |
| `allergen-information-expert` | Sonnet 5.5 | 5 | 75,795 | $1.52 |
| `gcp-architect` | Sonnet 5.5 | 2 | 42,398 | $0.85 |
| `restaurant-kitchen-expert` | Sonnet 5.5 | 3 | 35,237 | $0.75 |
| `business-strategist` | Sonnet 5.5 | 2 | 21,489 | $0.57 |
| `software-engineer` | Sonnet 5.5 | 1 | 3,356 | $0.10 |
| `security-engineer` | Sonnet 5.5 | 1 | 2,417 | $0.08 |

Three of the eleven team members were not called on during the kickoff and cost nothing.

## What this suggests about model and effort

Only one combination was run, the one in "How it was run". It produced the files in this folder, so that
is the combination these recommendations can vouch for. The other figures below are the same token counts
priced at another model's rates. A different model would not use exactly the same number of tokens, and
nobody has checked what it would write.

- **The model you run Claude Code on matters far more than the team's models.** The main session was
  $22.70 of the $32.50. The whole team was $9.79.
- **"Lower cost" saved about $3.** By default the architect, the security engineer, the strategist and
  the allergen specialist would have been on the stronger model, at twice the price. Their work here cost
  $3.02, so the default would have added about that much. The
  [clinic example](../clinic-booking-aws/USAGE.md) kept the default and shows the same thing from the
  other side. For a saving that small, keep the stronger model on the roles where a wrong answer is
  expensive.
- **For the set-up, use the strongest model you have, at high effort.** It is a one-off of about $10 and it
  writes the briefings every later session reads.
- **If you want to spend less, change the main session's model for the kickoff, not the team.** Priced at
  Opus 5.5 rates ($4 input, $20 output per million tokens) the main session's share of the kickoff would
  have been about $6.60 instead of $11.78, and the set-up about $5.90 instead of $9.78. This was not run.
- **High effort for the main session; medium was enough for the team.** The team members ran at medium
  and their research notes, reviews and mock-ups are what you see here. Medium for the main session and
  anything above high were not tried. Anthropic's own guidance for Fable 5.2 is to start at high.
