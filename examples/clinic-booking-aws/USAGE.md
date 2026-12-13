# What this example used

This page is not something the plugin writes. It was added afterwards, from Claude Code's own records of
the two runs that produced this folder, so you can see how much Claude usage a project like this takes.

**In short:** the set-up took about 23 minutes and the kickoff about 68. Together they would have cost
about **$36** at Anthropic's published API prices. Six tenths of that was the main Claude Code session, not
the team.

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
| Claude Opus 5.5 | $4 | $20 | $0.20 | $5 / $8 |
| Claude Sonnet 5.5 | $2 | $10 | $0.10 | $2.50 / $4 |

Prices are per million tokens.

## How it was run

| | Model | Effort |
| :--- | :--- | :--- |
| Main session (set-up and kickoff) | Claude Fable 5.2 | high |
| Team members on the "stronger" model: architect, security, HIPAA, legal, strategist | Claude Opus 5.5 | medium |
| Team members on the "faster" model: everyone else | Claude Sonnet 5.5 | medium |

The team's models are the default the plugin proposes. Nothing in the agent files sets an effort level;
medium is what Claude Code gave them. Set-up ran on Claude Code 2.1.337 on 6 December 2026, the kickoff on
2.1.346 on 12 December.

## The totals

| Step | Time | Calls to Claude | Cache writes | Cache reads | Output | Cost |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| Set-up (`/founding-team:assemble`) | 23 min | 60 | 291,421 | 10,970,104 | 136,012 | $10.55 |
| Kickoff (`/founding-team:kickoff`) | 68 min | 288 | 2,124,128 | 24,889,777 | 659,140 | $25.77 |
| **Both** | **91 min** | **348** | **2,415,549** | **35,859,881** | **795,152** | **$36.32** |

Input that was neither read from nor written to the cache came to 708 tokens in all, which is nothing.

## Set-up

One session did everything: read the templates, researched the industry (6 web searches and 2 pages
fetched in this run), wrote the proposal, then wrote 15 agents, two skills and the scaffolding. No team
exists yet at this point, so all of it ran on the main model.

Two things about this run differ from yours. The founder's answers were supplied up front instead of
across an interview, and the run finished by writing notes for the author on where the instructions were
unclear. The first makes it a little cheaper than a real run and the second a little dearer.

Three earlier test runs of the same step, on an earlier draft of the plugin, came to $6.70, $7.82 and
$8.61. Expect the set-up to land somewhere between $7 and $11.

## Kickoff

| Who | Runs | Calls | Cache writes | Cache reads | Output | Cost |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| Main session (Fable 5.2, high) | 1 | 53 | 267,328 | 8,192,299 | 117,651 | $10.62 |
| Team on Sonnet 5.5 (medium) | 17 | 171 | 1,295,438 | 14,327,288 | 434,247 | $9.01 |
| Team on Opus 5.5 (medium) | 9 | 58 | 507,206 | 2,084,668 | 101,664 | $4.99 |
| A one-minute second run of the command later that day, which made two small edits | 1 | 6 | 54,156 | 285,522 | 5,578 | $1.15 |
| **Total** | | **288** | **2,124,128** | **24,889,777** | **659,140** | **$25.77** |

### By stage

The main session's share is split by the time of day each stage started, so treat these as approximate.

| Stage | Time | Team runs | Main session | Team | Stage cost |
| :--- | ---: | ---: | ---: | ---: | ---: |
| 1. First research (five questions, then the requirements updated) | 13 min | 6 | $2.09 | $3.93 | $6.02 |
| 2. Mock-ups (five journeys, four reviews, three rounds of fixes) | 47 min | 12 | $5.74 | $8.29 | $14.03 |
| 3. Roadmap (seven specialists consulted) | 8 min | 8 | $2.79 | $1.79 | $4.58 |

The mock-ups are more than half of the kickoff. The single largest item in the whole example is the
designer fixing the mock-ups after the four reviews: $2.88.

The times include the founder's replies, which here came within a minute because another Claude session
was playing the founder. With a person reading and clicking through mock-ups, allow longer.

### By team member

| Team member | Model | Runs | Output | Cost |
| :--- | :--- | ---: | ---: | ---: |
| `ui-ux-designer` | Sonnet 5.5 | 5 | 279,921 | $5.48 |
| `legal-privacy-advisor` | Opus 5.5 | 3 | 46,776 | $2.15 |
| `product-manager` | Sonnet 5.5 | 5 | 91,822 | $1.93 |
| `aws-architect` | Opus 5.5 | 2 | 31,984 | $1.34 |
| `physical-therapy-practice-expert` | Sonnet 5.5 | 5 | 50,480 | $1.23 |
| `hipaa-compliance-expert` | Opus 5.5 | 2 | 14,907 | $0.90 |
| `software-engineer` | Sonnet 5.5 | 2 | 12,024 | $0.38 |
| `business-strategist` | Opus 5.5 | 1 | 3,525 | $0.30 |
| `security-engineer` | Opus 5.5 | 1 | 4,472 | $0.29 |

Six of the fifteen team members were not called on during the kickoff and cost nothing.

## What this suggests about model and effort

Only one combination was run, the one in "How it was run". It produced the files in this folder, so that
is the combination these recommendations can vouch for. The other figures below are the same token counts
priced at another model's rates. A different model would not use exactly the same number of tokens, and
nobody has checked what it would write.

- **The model you run Claude Code on matters far more than the team's models.** The main session was
  $22.32 of the $36.32. The whole team was $14.00.
- **Keep the plugin's default for the team.** The five roles on the stronger model cost $4.99. On the
  faster model the same work would have been about $2.50. Saying "lower cost" in the proposal would have
  saved about $2.50 of $36, on the roles where a wrong answer is most expensive.
- **For the set-up, use the strongest model you have, at high effort.** It is a one-off of about $10 and it
  writes the briefings every later session reads.
- **If you want to spend less, change the main session's model for the kickoff, not the team.** Priced at
  Opus 5.5 rates the main session's share of the kickoff would have been about $6 instead of $10.62, and
  the set-up about $6.40 instead of $10.55. This was not run.
- **High effort for the main session; medium was enough for the team.** The team members ran at medium
  and their research notes, reviews and mock-ups are what you see here. Medium for the main session and
  anything above high were not tried. Anthropic's own guidance for Fable 5.2 is to start at high.
