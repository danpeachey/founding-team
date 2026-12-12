# Templates: folder READMEs and the research brief

Short files that tell the founder, and any future session, what each folder is for. Create each only if it
does not already exist.

## `requirements/plans/README.md`

````markdown
# Plans

One file per feature, written by the `plan-feature` skill before anything is built.

Each plan has a status at the top:

- **Draft**: being worked out. Nothing is built from a draft.
- **Approved**: {{FOUNDER}} has said yes. This is what gets built.
- **Superseded**: replaced by a later plan, which it links to.

Every plan starts with an "In plain words" section and a "Decisions for you" list. If you read nothing
else, read those.

If building shows a plan was wrong, the plan is corrected here; the code does not quietly go its own way.

| Plan | Status | Date |
| :--- | :--- | :--- |
| *(none yet)* | | |
````

## `experiments/README.md`

````markdown
# Experiments

Where uncertain work starts. One folder per experiment, created by the `run-experiment` skill.

Each folder has a `README.md` with the same headings: the question, what was tried, what was found, the
decision, and what it changes. It opens with a few lines in plain words.

Three rules:

1. **One question per experiment**, with the rule for "yes" and "no" written down before it is run.
2. **The code here is disposable.** It can be rough. It never moves into `{{CODE_DIR}}`; what graduates is
   the finding.
3. **"No" is a result.** A write-up that says something did not work stops the team trying it again.

| Date | Experiment | Question | Answer |
| :--- | :--- | :--- | :--- |
| *(none yet)* | | | |
````

## `research/README.md`

````markdown
# Research

Notes worth keeping and citing: how the industry works, which rules and standards apply, what competitors
do, what customers said. Files are named `<YYYY-MM-DD>-<topic>.md`.

Two rules:

1. **Every fact has a source, the date, and how we know it**: *read* (on the primary source: the
   regulator, the standard, the vendor's own page), *excerpt* (a search result or a summary of the page) or
   *general knowledge* (not checked).
2. **Research goes out of date.** Check a fact before a decision depends on it, and correct the note when
   it turns out to be wrong.

| Date | Note | What it covers |
| :--- | :--- | :--- |
| {{DATE}} | [Domain brief]({{DATE}}-domain-brief.md) | The industry, the rules that apply, the buyers and the existing tools, as researched when the team was set up |
````

## `research/<date>-domain-brief.md`

This is the research you did in step 3, written down so the agents have something in the repository to
read and cite. Write what you found, not what you already believed.

````markdown
# Domain brief: [WRITE: the industry, specifically, and the country or countries]

**Date:** {{DATE}}. **Written by:** the set-up session, from web research and the founder's own account.
**Status:** a first pass; verify before a decision depends on it.

Each claim is labelled with how we know it: *(from the founder)*, *(read)* on the primary source,
*(excerpt)* from a search result or a summary of the page, or *(general knowledge)*, meaning not checked.

## In plain words

[WRITE: five or six lines: the most important things a newcomer should know about building software for
this field.]

## How the work is done

[WRITE: the lifecycle of the work, the roles and handoffs, the vocabulary with precise meanings, and the
real-world dependencies. Source and date for each substantive claim.]

## What governs it

| Rule, standard or specification | Published by | Version or date | Mandatory? | What it means for {{PROJECT}} | Source and how known ({{DATE}}) |
| :--- | :--- | :--- | :--- | :--- | :--- |
[WRITE: one row each. "None identified" if so, with what you searched.]

## Who buys, and how

[WRITE: the buyer, the budget, the steps and hoops, what they check first. Sources.]

## What already exists

| Product | Who it is for | How it charges | What it has taught buyers to expect | Source and how known ({{DATE}}) |
| :--- | :--- | :--- | :--- | :--- |
[WRITE: three to six rows. Label each price read, excerpt or general knowledge.]

## What I could not confirm

[WRITE: the claims above that rest on a secondary source or on general knowledge, and the questions the
research raised and did not answer. These are the first things to check.]
````
