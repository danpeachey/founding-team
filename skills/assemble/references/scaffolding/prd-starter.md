# Template: the starter PRD

**File:** `requirements/main_prd.md`, only when the project has no requirements document.

**If the project already has a requirements document**, do not create this file and do not touch theirs.
Write `research/<date>-set-up-notes.md` instead, containing only sections 1, 3, 9 and 10 of the template
below (the founder's guidance, the goal, the riskiest assumptions, the open questions), under the title
"Set-up notes", with a first line saying which document holds the requirements. List it in the proposal.

## Fill notes

- This is a first draft built from one conversation. Its job is to give the team something true to read on
  day one and to show the founder what a requirements document looks like. It must not pretend to be more
  finished than it is.
- **Write down only what the founder said or what the research found.** Do not invent features, metrics or
  personas to fill the sections. Where the interview did not cover something, put it under Open questions.
- "Riskiest assumptions" is the most useful section. From the interview and the research, name the three to
  five things that must be true for this product to work and that nobody has checked. Each is a candidate
  for the `run-experiment` skill, and the handover tells the founder to start there.
- Requirement IDs: choose two or three short prefixes that suit the product (`BOOK-`, `PAY-`, `ACCT-`) and
  number from 01. Write at most a handful of requirements, only for what the founder described.
- Keep the founder's own phrasing in the guidance section.
- Decisions you would like to make about how the product behaves, which the founder has not made, go in
  open questions. They are not requirements yet.

## Template

````markdown
# {{PROJECT}}: product requirements

**Status:** First draft, written {{DATE}} from the set-up conversation. Not yet reviewed line by line.
**Owner:** `product-manager`. {{FOUNDER}}'s guidance in section 1 overrides everything else in this
document and is changed only by {{FOUNDER}}.

## 1. Guidance from the founder

[WRITE: what the founder said about what they are building and why, kept close to their own words, as a
short paragraph or a few bullets. Include any rule or constraint they stated.]

## 2. What it is

[WRITE: two or three sentences: the product, the problem it solves, and for whom.]

## 3. The goal

[WRITE: what the founder said success looks like, and by when if they said. If no measurable target was
given, say so and list "how will we measure success?" under open questions.]

## 4. Who it is for

[WRITE: one short entry per kind of person, from the interview: who they are, what they are trying to get
done, what gets in their way today. Mark each as "from the founder" or "from research (source)". Where the
person who pays differs from the person who uses it, say so.]

## 5. What it does

Requirements are added here as they are agreed. Each has an ID, a priority (`Must`, `Should`, `Could`) and
an acceptance criterion that can be tested.

| ID | Requirement | Priority | Acceptance criterion |
| :--- | :--- | :--- | :--- |
[WRITE: at most a handful of rows, only for what the founder described. Where the acceptance criterion is
not yet known, write "to be defined" and add an open question.]

## 6. Targets that apply to everything

[WRITE: anything known about speed, availability, accessibility, devices, languages or regions. Include
"Accessibility: WCAG 2.2 AA (a default proposed at set-up, not yet confirmed by the founder)". Anything not discussed becomes an open question, not an invented number.]

## 7. Rules and standards that apply

[WRITE: from the research, each with its source and the date read: the laws, standards and specifications
that govern this product and, in one line each, what they require of it. Point to
`research/{{DATE}}-domain-brief.md` for detail. "None identified" if so.]

## 8. Out of scope

[WRITE: anything the founder said they are not doing, and anything you recommended leaving out that they
agreed with. If nothing was said, write "Nothing ruled out yet" and keep the section.]

## 9. Riskiest assumptions

Things that must be true for this to work and that nobody has checked yet. Each is a candidate for the
`run-experiment` skill, cheapest first.

| # | We are assuming… | If we are wrong… | Cheapest way to find out |
| :--- | :--- | :--- | :--- |
[WRITE: three to five rows.]

## 10. Open questions

[WRITE: every question the interview left open, each with who can answer it (the founder, a customer, a
specialist, an experiment). Include the provisional choices made in set-up: the stack, and anything the
founder asked you to recommend.]

## Change log

- {{DATE}}: first draft from the set-up conversation.
````
