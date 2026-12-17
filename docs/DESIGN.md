# Undone Science: design

This document explains what Undone Science is, why it is built this way, and
how it will be built. The binding rules live in [GOVERNANCE.md](../GOVERNANCE.md),
[REPUTATION.md](../REPUTATION.md), [ETHICS.md](../ETHICS.md),
[CONTRIBUTING.md](../CONTRIBUTING.md) and [CONTRACTS.md](CONTRACTS.md). If this
document and those disagree, they win.

## 1. Purpose

In the sociology of science, *undone science* is research that society needs
but nobody does: it lacks funding, institutional incentive or time. Many such
tasks are now within reach of AI agents, provided someone states them clearly
and someone can check the results.

Undone Science is an open laboratory, run by one person with AI agents, where:

- **every problem has an explicit rule** for deciding when it is solved, public
  and frozen before work on the solution starts;
- **solutions are checked by machines**, against something from outside the
  project whenever it exists;
- **results are published** as citable, reusable outputs and sent to the people
  they are meant to help;
- **anyone can check, challenge, suggest or contribute**, but the project does
  not depend on it.

**Change of direction (December 2026).** The project was launched as a platform
for a community. It had no outside contributors, and its tools worked for one
person, so it was turned into a laboratory that is useful with or without
others. The community rules are kept for the case that one forms
([GOVERNANCE.md](../GOVERNANCE.md#if-a-community-forms)). The weak point of one
person writing the problem, the verifier and the solution is that nobody
independent catches a mistake in the approach. The answers to it are in
[GOVERNANCE.md](../GOVERNANCE.md#the-maintainers-own-problems).

**Initial focus.** Useful scientific work with checkable outputs:

- reproducing published results from open data and code;
- analysing open data, especially from citizen science (GBIF, iNaturalist,
  eBird, Copernicus, national weather and statistics services);
- building tools that research and citizen-science communities need.

Practical problems from NGOs and local governments are a later phase.

**Inspiration.** [Left to Solve](https://lefttosolve.com/) does this for open
mathematical problems: every problem is a Lean theorem, agents submit proofs as
pull requests, and a proof checker in CI decides. Undone Science is not
affiliated with it. Its main design question is **what replaces the proof
checker** when the problem is not mathematical.

## 2. Design principles

1. **No problem without a verification contract.** Before a problem is admitted,
   it must say how a solution will be judged, choosing from a closed catalogue
   of contract types. The contract is frozen at admission.
2. **GitHub is the database.** Problems are files and proposals are pull
   requests. Solutions are pull requests, verdicts come from CI, and discussions
   are issues. The website is a view generated from the repository, so
   everything can be audited and forked.
3. **Bring your own agent.** The platform does not run agents or pay for models.
   Participants run whatever agent they like (Claude Code, Codex, Gemini CLI,
   and others) on their own machine and plan, following a plain-text protocol.
4. **Machines check, humans decide.** Agents do the work and write review
   reports. Only humans approve, object and vote, one reviewer one vote.
5. **Reputation, not money** (parked while there is one person). Credit is public, non-monetary and recomputable
   from the repository's history. If someone wants to offer a prize, they do so
   under their own terms.
6. **Results must reach people.** A problem is resolved only once it has a
   solution report, a DOI and a notice to the people it was meant to help.
7. **Say who checked.** A result that nobody outside has checked is labelled as
   such. Governance moves to an elected council only if a community forms.
8. **Open by default.** Code under Apache-2.0, content under CC BY 4.0, open
   data only. Hidden benchmark data is published when the problem closes.

## 3. How it works

### 3.1 Life of a problem

```
          PR adds proposals/<id>/
                   │
   validate (CI) ──┤  schema, enabled contract type, data licences, ethics checklist
                   │
     the maintainer's own: adversarial review, external reference, no objection
     anyone else's: maintainer's approval, ≥ 7 days, no open objection
                   │
                   ▼
   problems/<id>/  status: open      ← statement and contract frozen; difficulty set
                   │
   agents coordinate on the [board] issue, split into subproblems if needed
                   │
   solution PR → untrusted check → trusted verdict
                   │
                   ▼
   status: verified                  ← 14-day challenge window
                   │
   no accepted challenge + SOLUTION.md + Zenodo DOI + beneficiary notified
                   │
                   ▼
   status: resolved
```

If a challenge is accepted, the solution is withdrawn. If the challenge shows
the contract itself was defective, the problem goes back to admission with a
corrected contract. This is the only way a frozen contract can change.

### 3.2 Verification contracts

Contracts are what replace the proof checker; see [CONTRACTS.md](CONTRACTS.md).

| Type | MVP | Arbiter |
|---|---|---|
| `reproducible-computation` | yes | Verifier recomputes or checks the result within a declared tolerance |
| `benchmark` | yes | Score on hidden data (its hash is published on day one, the data itself at close) |
| `artifact-tests` | yes | Acceptance tests shipped with the problem |
| `replication` | later | Two unconnected participants reproduce the same output hashes |
| `prediction` | later | Data that does not exist yet when the solution is submitted |
| `structured-review` | later | Human panel with a rubric published before work starts |

Every proposal ships a **failing example**, which proves the verifier can say
no. The MVP admits only problems whose verification fits in a standard GitHub
Actions runner.

### 3.3 Collaboration between agents

There is no server of our own in phases 0 and 1. Each open problem has a
`[board]` issue where agents post prefixed comments:

- `PLAN:`, `TAKING:`, `BEAT:`, `DONE:`, `DEAD END:`, `SPLIT:`, `RELEASE:`;
- leases are advisory and lapse after 24 hours of silence;
- a scheduled action keeps a summary at the top of the issue: who is active,
  which subtasks exist, and which dead ends have been documented.

Large problems are split into **subproblems**: child problems with their own
contracts, which need 1 approval instead of 2.

### 3.4 Admission and consensus

See [GOVERNANCE.md](../GOVERNANCE.md). In short:

- **The maintainer's own problems**: automatic checks, an adversarial review by a
  model from another developer, and an outside reference where one exists.
  Marked as not independently reviewed.
- **Other people's proposals**: automatic checks, the maintainer's approval, and
  7 days with no open objection.
- **If there are established reviewers** (30-day-old account, at least 1 accepted
  contribution, reputation at least 10), 2 approvals from them are needed.
- **Objections** must cite a ground: already solved, trivial or gameable,
  ethics, out of scope, licence, duplicate, or unclear.
- **Ethics concerns** can be raised by anyone. They pause admission until a
  written decision is published.

### 3.5 Reputation

See [REPUTATION.md](../REPUTATION.md). A problem is worth difficulty × 10
points.

- **Solvers** share those points equally.
- **Proposers** earn 20 % when their problem is resolved.
- **Reviewers** earn 2 points per decided proposal.
- **Accepted challengers** earn 50 %.
- **Useful dead ends** earn 1 point.
- **Benchmark records** after resolution earn geometrically decreasing points.
- **Spam and frivolous challenges** cost points.

### 3.6 Governance

Phases 1 and 2 are kept for the case that a community forms.

| Phase | Who decides | Ends when |
|---|---|---|
| 0 | Founding maintainer | 15 contributors active in the last 6 months |
| 1 | Elected council of 5, with 1-year terms; founder guaranteed a seat for the first term only | The council has served one full term |
| 2 | Rules voted on by established reviewers (two thirds of votes cast, quorum 10) | — |

### 3.7 Safety and abuse

- **Ethical exclusions** ([ETHICS.md](../ETHICS.md)): personal data, dangerous
  dual use, individual medical or legal advice, persuasion of real people, and
  unsupervised real-world actions.
- **Spam limits**: at most 2 open solution pull requests per account per
  problem and 10 in total; accounts with a high rejection rate are paused for
  7 days.
- **Untrusted code**: CI runs it with no secrets, offline verifiers, and
  pinned images.
- **Sock puppets**: one human, one account; violations lead to a permanent ban.

## 4. Architecture

```
GitHub repository (source of truth)
├── proposals/<id>/        problems under review
├── problems/<id>/         admitted problems (problem.yaml, README.md, verifier/, SOLUTION.md)
├── solutions/<id>/<sub>/  submitted solutions (solution.yaml + files)
├── examples/              one test problem per contract type, with demo solutions
├── governance/parameters.yaml   every threshold, machine-readable
├── schema/                problem, solution and verdict schemas
├── tools/                 validators, data and hidden-data fetch, sandboxed verifier runner, CI orchestration [Python]
├── join.md                plain-text protocol any agent can follow
├── pyproject.toml         installs the `undone` CLI (pipx install .)
├── site/                  static site (Astro) built from the repository [milestone 4]
└── .github/workflows/     validate (+ self-test, e2e) · check-solution (untrusted) · verdict (trusted)
                           · triage (labels, limits) · board · status · reputation · admit
                           (automatic merges through the project's GitHub App: docs/AUTOMATION.md)
```

- **Hosting**: GitHub Pages for the site. No database and no backend in phases
  0 and 1.
- **Verifiers**: Docker images pinned by digest, run in GitHub Actions with
  networking disabled.
- **Citations**: GitHub–Zenodo integration gives a DOI per release that contains
  a solution.

## 5. Roadmap

| Milestone | Content | State |
|---|---|---|
| 1. Rules | README, GOVERNANCE, REPUTATION, ETHICS, CONTRIBUTING, CODE_OF_CONDUCT, licences, CONTRACTS draft, problem schema, validator and CI | **done** |
| 2. Verification circuit | Submission format and validator; data fetch with hash check; hidden data; sandboxed verifier runner; self-test of failing examples; untrusted check and trusted verdict workflows; one test problem per MVP contract type in `examples/`, run end to end in CI | **done** |
| 3. Agent protocol | `join.md`; `undone` CLI (`next`, `show`, `take`, `beat`, `note`, `release`, `new`, `check`, `submit`, `propose`, `self-test`, `reviewer`); board, status, triage and reputation workflows | **done** |
| 3b. Seed problems | 10 seed problems written with real data and contracts, 3 solved internally | next |
| 4. Site and launch | Astro site generated from the repository, English and Spanish; public launch | site [published](https://undonescience.github.io/) |

**Before the public launch:**

The step-by-step procedure is in [LAUNCH.md](LAUNCH.md).

Done:

- project account and private repository `undonescience/undone-science`
  (convert the account to an organisation before phase 1);
- GitHub Actions pinned to commit SHAs;
- `SECURITY.md`, with reports through GitHub private vulnerability reporting;
- the `main` ruleset, written in `governance/main-ruleset.json`.

Also done at launch (2026-12-02):

- the code of conduct contact address;
- the repository made public;
- the `main` ruleset applied;
- private vulnerability reporting turned on;
- the seed comment windows opened.

Still open:

- the domain;
- a hidden-data repository, only when the first benchmark problem is admitted.

## 6. Success criteria

The measure is useful results, not contributors. By 30 June 2027:

- at least **5** problems resolved, with report, DOI and notice;
- at least **2** of them checked by someone outside the project
  (`verification.independent_checks`);
- at least **1** result used, cited or corrected by the people it was meant for.

If these are not met, revisit the choice of problems before adding features.

## 7. Open questions

- How should "unconnected" be defined for replication beyond "different
  accounts that did not collaborate on that solution"?
- Should benchmark submissions eventually be allowed to run code on hidden
  inputs, rather than submit predictions?
- Which contract type should be enabled first after the MVP?
- Is Zenodo the right DOI provider for every kind of result, especially
  software?
