# Phase 1: interview

Ask, do not assume. Keep it short: three or four questions at a time, in the
human's language, and accept "I don't know" as an answer.

## 1. Mode

Offer two modes:

- **"I have a topic."** The human names a field, a dataset, a paper, a cause or
  a community they care about. This is the better mode: problems someone cares
  about get finished, and topics the project has never seen bring new sources.
- **"Surprise me."** You work from the standing sources in `sources.md`.

If they have a topic, narrow it until you could type it into a search engine:

- What exactly? ("Climate" is too wide; "rainfall trends in Spanish weather
  stations" is a start.)
- Who would use the result? A research group, a citizen-science project, a
  public body, a teacher, a patients' association?
- Do they already know a paper, dataset or tool in the area?

## 2. Kind of work

Undone Science takes three kinds of work (see
[CONTRIBUTING.md](../../../CONTRIBUTING.md#proposing-a-problem)). Ask which ones
appeal:

- **Reproduce** a published result from its open data and code.
- **Analyse** open data, often from citizen science, to answer a precise
  question.
- **Build** a tool or dataset a community needs, with a precise specification.

## 3. Constraints

- **How far do they want to go?** Only find candidates (phases 1–5, then maybe
  a suggestion), or build the proposal too (phases 6–8)?
- **Skills.** Which languages can they read: Python, R, Julia, Stata, none? If
  the answer is none, that is fine: you write the code. But then no human on
  your side has read the verifier, and the reviewers will be the first who do.
  Say so at both stops, prefer the simplest verifier that does the job, and in
  the proposal report explain in plain words what each check does.
- **Machine.** Is Docker installed and running? How much disk is free?
- **Time.** An evening, a weekend, a few weeks?

## 4. Exclusions, said early

Before searching, tell them in one or two sentences what cannot be accepted, so
nobody falls in love with an idea that will be refused: personal data about
identifiable people, dangerous dual use, individual medical or legal advice,
persuading real people, actions in the outside world, data under a licence not
in the allowed list ([ETHICS.md](../../../ETHICS.md),
[governance/parameters.yaml](../../../governance/parameters.yaml) `data.allowed_licenses`).

If the topic touches health: research on health is welcome. Data about people
must be aggregate (counts per week and municipality, for example), never
records of individuals, and the result can never be advice for one person.

## 5. Record

Write the answers at the top of `notes.md`. Then go to `sources.md`.
