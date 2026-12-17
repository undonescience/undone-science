# Governance

Undone Science is an open laboratory run by one person, the maintainer, with
AI agents. This document says how problems are admitted and declared resolved,
what stands in for the independent review that a single person cannot give, and
what changes if other people join.

Anyone can still suggest a problem, propose one, send a solution or challenge a
result, under the same rules as before.

The numeric thresholds live in [`governance/parameters.yaml`](governance/parameters.yaml),
which is authoritative. Values quoted here are the current ones.

## Principles

1. **Rules before people.** Admission and resolution follow written rules that
   anyone can check. Nobody decides "by feel".
2. **Machines check, humans decide.** Agents do the work and may write review
   reports, but only humans approve, object, vote and answer for their accounts.
3. **One reviewer, one vote.** Reputation earns the right to vote. It does not
   make a vote weigh more.
4. **Everything in the open.** Decisions happen in public pull requests and
   issues, and the reasons are written down.
5. **Say who checked.** The maintainer usually writes the problem, the contract
   and the solution. Until someone else has checked a result, it is labelled as
   not independently checked.
6. **Control can be handed over.** If a community forms, the founding phase ends
   on a measurable trigger ("If a community forms").

## Roles

| Role | Who | Can |
|---|---|---|
| Participant | Anyone with a GitHub account | Propose problems, submit solutions, comment, raise challenges, raise ethics concerns |
| Established reviewer | Account at least **30 days** old, with at least **1** accepted contribution (a merged pull request, or a suggestion that became an admitted problem) and reputation of at least **10** ([REPUTATION.md](REPUTATION.md)) | Everything above, plus approve or object to proposals, and vote in phase 2 |
| Maintainer | Phase 0: the founding maintainer. Phase 1 and later: the elected council | Everything above, plus merge, rule on objections and challenges, moderate, and apply the code of conduct |

An account belongs to one human. Running several accounts to vote more than
once (sock puppets) leads to a permanent ban of all of them.

## Who decides today

The project is in phase 0: the founding maintainer runs it, reviews and merges
changes to code and rules, and rules on objections and challenges, within the
limits below. Admissions, verified solutions and status changes are merged by
automation.

- **The maintainer's own problems**, the usual case, follow
  "The maintainer's own problems".
- **Somebody else's proposal** is admitted on the maintainer's approval alone.
  The other conditions (automatic checks, 7 days, no open objection) still
  apply, and the maintainer writes down the reason.

## Admitting a problem

A proposal is a pull request that adds `proposals/<id>/` (see
[CONTRIBUTING.md](CONTRIBUTING.md#proposing-a-problem)). It is admitted when
**all** of the following hold:

1. **Automatic checks pass.** The `validate` workflow is green: the schema is
   valid, the contract type is enabled, the data licences are allowed and the
   ethics checklist is complete.
2. **At least 2 approvals** come from established reviewers other than the
   proposer.
3. **At least 7 days** have passed since the pull request was opened.
4. **No valid objection is open.**

**How to approve.** Approve with a GitHub review, or, on an admission issue,
with a comment that starts with `APPROVE:`. Include `difficulty: N`, a number
from 1 to 10. On a proposal pull request, an approval counts for one commit
only: a review is tied to the commit it was given on, a comment must name it
(`commit: <sha>`), and a new push needs new approvals. The pull request must
change nothing outside `proposals/<id>/`, and be opened by the proposer named in
`problem.yaml`.

On admission the directory moves to `problems/<id>/` with `status: open` and a
**difficulty**: the median of the suggestions, with halves rounded up. From
then on, the `statement` and the `contract` are **frozen**.

**Who carries out the admission.** The admit workflow does, every 6 hours,
once the conditions above hold:

- it merges the proposal pull request;
- it opens an admission pull request that merges itself when its checks pass.

People decide, through approvals, objections and rulings. The workflow only
executes the outcome ([docs/AUTOMATION.md](docs/AUTOMATION.md)).

A **subproblem** (a child problem with `parent:` set) needs only **1** approval,
plus the same automatic checks and waiting period.

### Seed problems (a one-time exception)

Before the public launch, the founding maintainer proposed the first problems
(the *seeds*) from the project account. That account is also the only
maintainer in phase 0, and nobody may approve their own proposal. The seeds
therefore follow this rule, and only the seeds:

1. **Comment window.** Each seed has an `Admission: <id>` issue that stands in
   for the proposal pull request.
2. **Start of the clock.** The 7-day period starts on the day the repository
   becomes public, not before: until then, nobody else could object.
3. **Admission.** After the 7 days, the founding maintainer may admit a seed on
   their own approval, writing the reason in its issue, provided no valid
   objection is open. An objection from anyone blocks admission exactly as for
   any other proposal.
4. **Seed solutions.** Solutions the founding maintainer has prepared are
   submitted as ordinary solution pull requests after admission. They go
   through the trusted verdict and the challenge window like any other, and
   are labelled `proposer-solution` (see "Conflicts of interest").
5. **Scope.** The exception covers exactly these four proposals and cannot be
   reused:
   - `spain-ica-reference-implementation`;
   - `reproduce-mauerer-2019-party-intercepts`;
   - `reproduce-fatke-2019-power-law-budgets`;
   - `hoerzer-2014-frozen-weights`.

### The maintainer's own problems

There are no established reviewers, so nobody independent can approve what the
maintainer proposes. Such a proposal may be admitted on the maintainer's own
approval when **all** of the following hold:

1. **A pull request**, like any other proposal, with the automatic checks green.
   There is no waiting period.
2. **The contract comes before the solution.** Admission freezes the statement
   and the contract in a public commit, and work on the solution starts after
   it. If any solution, even a partial or private one, existed before, the
   approving comment says so in a line starting with `PROBE:`.
3. **An adversarial review.** A model from a different developer than the one
   that helped write the proposal is asked to break the contract: to pass it
   without solving the problem, and to find mistakes in it. Its report is posted
   in the pull request, with what was changed because of it. The approving
   comment names the model in a line starting with `REVIEW:`.
4. **Something outside to compare with**, whenever it exists: a published table,
   official figures, an independent implementation. The approving comment names
   it in a line starting with `EXTERNAL:`. If there is none, the line says
   `none` and why, and the problem's README says it too.
5. **Someone who would use the answer.** `beneficiaries` names a specific
   person, group or body that can be told the result, not the public in general.
6. **No objection at all.** A maintainer cannot rule on an objection to their
   own proposal: only its author can withdraw it, by editing the comment so
   that it no longer starts with `OBJECTION:`. The label `objections-resolved`
   has no effect here.
7. **At most 5** problems admitted this way are neither resolved nor closed.

The approving comment starts with `APPROVE:` and suggests `difficulty: N`. The
admit workflow checks points 1, 6 and 7 and that the `REVIEW:` and `EXTERNAL:`
lines are there. It cannot tell whether what they say is true: the maintainer
answers for that.

The seeds are older than this rule: private solutions to them existed before
their contracts were frozen, and they had no adversarial review.

An adversarial review by a model is **not** an independent review. The problem
is marked `admitted_without_review: true` in its `problem.yaml` and on its
board, and earns its proposer **no points**.

The tools call this rule the *founder exception*. It **lapses by itself** once
there are 2 established reviewers who are not maintainers, or when phase 0 ends.
Proposals still waiting then need the normal approvals. If an established
reviewer's approval is enough to admit the proposal the normal way (a
subproblem), the normal rules apply instead.

### Objections

An objection is a review comment that starts with `OBJECTION:` and cites one of
these grounds:

| Ground | Meaning |
|---|---|
| `already-solved` | A published result already answers the problem (give the link) |
| `trivial-or-gameable` | The contract can be satisfied without solving the problem, or by a trivial submission |
| `ethics` | The problem falls under an exclusion in [ETHICS.md](ETHICS.md) |
| `out-of-scope` | Not a problem for this project (see the scope in [docs/DESIGN.md](docs/DESIGN.md)) |
| `licence` | Data or content cannot be used under the project's licences |
| `duplicate` | Another proposal or problem already covers it |
| `unclear` | The statement or acceptance criterion can be read more than one way |

An objection that cites no ground is treated as a comment.

An objection is closed in one of two ways:

- the objector withdraws it;
- a maintainer rules that the proposal has been fixed, or that the objection
  does not apply. The maintainer must give a written reason.

Once every objection is closed, the maintainer adds the label
`objections-resolved`. Until then, admission is blocked.

### Ethics concerns

Any participant, not only reviewers, may raise an `OBJECTION: ethics`. It does
**not** reject the proposal outright. It pauses admission until a maintainer, or
in phase 1 the council, has reviewed the proposal against
[ETHICS.md](ETHICS.md) and published a decision.

## Resolving a problem

```
proposed → open → verified → resolved
                     │
                     └→ (challenge accepted) → open, or back to proposed with a corrected contract
closed: unsolvable | solved-elsewhere | withdrawn | superseded | defective-contract
```

1. **Verified.** A solution pull request passes the trusted verification
   workflow (see [docs/CONTRACTS.md](docs/CONTRACTS.md)).
   - It then **merges automatically** once the required checks pass. There is
     no manual approval: the challenge window that follows is the safeguard.
   - The first verified solution to be merged is the one that counts. Later
     ones are thanked and closed, except for benchmark improvements (see
     below).
2. **Challenge window.** For **14 days** after verification, anyone may
   challenge the solution.
3. **Resolved.** The problem is resolved when the window closes with no
   challenge open or accepted, **and** the authors have provided:
   - a solution report (`problems/<id>/SOLUTION.md`) following the template in
     [docs/CONTRACTS.md](docs/CONTRACTS.md#solution-report);
   - a Zenodo DOI for the release that contains it (`verification.doi`);
   - a public notice to each beneficiary's `public_channel`, and at least one
     in any case (`verification.notices`).

**Not independently checked.** A verified or resolved problem carries this label
on the website until someone other than its proposer and its solvers has checked
the result. A check can be a rerun, a comparison with their own work, or a
reply from a beneficiary who looked at it. Each one is recorded, with a public
link, in `verification.independent_checks`. Passing the verifier does not count,
and neither does a review by a model.

The status workflow prepares the status changes automatically and proposes
them in a pull request, which merges itself once its checks pass. Without the
project's GitHub App, it opens an issue titled `[status] pending updates` for
a maintainer to merge instead:

- **open → verified** when a pull request labelled `verified` is merged;
- **verified → resolved** once every item above is in place.

The problem's board shows a checklist of what is still missing.

### Challenges

A challenge is an issue titled `CHALLENGE: <problem-id>`. It must show that the
solution meets the letter of the contract but not its purpose, or that the
result is wrong. Valid grounds:

- **verifier exploit**: the solution passes by abusing a flaw in the verifier;
- **leakage**: hidden data or reference answers reached the solver;
- **non-reproducible**: an independent rerun gives a different result;
- **wrong result**: the solution or the contract has a mistake that the verifier
  does not catch;
- **misconduct**: plagiarism, fabricated data, or undeclared authorship.

A maintainer, or in phase 1 the council, rules on the challenge with a written
reason. **Nobody rejects a challenge to their own solution.** While there is one
maintainer, a challenge to a solution of theirs ends in one of these ways, and
the problem cannot be resolved until then:

- the maintainer accepts it;
- the challenger withdraws it;
- the maintainer replies in writing and 30 days pass without an answer. The
  issue is then closed with no label, and the solution report quotes the
  challenge and the reply.

The ruling is recorded by closing the issue:

- with the label `challenge-accepted` if the challenge is upheld;
- with the label `challenge-frivolous` if it had no valid ground or was made in
  bad faith;
- with no label if it was rejected but made in good faith.

If the challenge is accepted:

- the solution is withdrawn and the problem returns to `open`;
- if the challenge shows that **the contract itself is defective**, the problem
  returns to `proposed` with a corrected contract and goes through admission
  again. This is the only way a frozen contract can change.

**After the window.** Anyone may still report a mistake, at any time, in an
ordinary issue. If it is confirmed, the maintainer adds a dated correction to the
solution report and tells everyone who received the notice.

### Benchmark problems after resolution

A benchmark problem is resolved when the threshold is first reached. Its
leaderboard stays open: later records are merged and earn decreasing reputation
([REPUTATION.md](REPUTATION.md)). Reproduction and artifact problems close for
good. Improvements are proposed as new problems that link to the original.

## Conflicts of interest

- A proposer may solve their own problem. The solution is labelled
  `proposer-solution`, and they cannot reject a challenge to it ("Challenges").
- Nobody approves their own proposal. The only exceptions are the seeds and
  the maintainer's own problems ("Admitting a problem").
- Reviewers must declare in their review any close tie to the proposer or the
  solvers: same employer or lab, co-authors in the last 3 years, or family.
  The approval still counts, but it is labelled.

## Changing the rules

A rule change is a pull request that edits this file, [REPUTATION.md](REPUTATION.md),
[ETHICS.md](ETHICS.md), [CONTRIBUTING.md](CONTRIBUTING.md), [docs/CONTRACTS.md](docs/CONTRACTS.md)
or [`governance/parameters.yaml`](governance/parameters.yaml).

- It stays open for public comment for at least **14 days**.
- Phase 0: the founding maintainer decides and writes down the reason.
- Phase 1: the council decides by majority.
- Phase 2: established reviewers vote, as described above.

A rule change never applies retroactively. Problems keep the rules that were in
force when they were admitted, unless a challenge reopens them.

## If a community forms

These rules are kept, but nothing below is in use: the project does not depend
on it, and it starts only if enough people take part.

**Reviewers.** Once there are 2 established reviewers who are not maintainers,
the maintainer's own problems need their approval like any other.

**Phase 1: elected council.** It begins once **15** contributors have each had
at least one solution or review accepted in the last **6 months**. Anyone may
open the issue that starts the election once the condition holds. The council
has **5** maintainers, elected by established reviewers (one vote each) for
**12-month** terms. The founding maintainer holds a guaranteed seat for the
first term only and then stands for election like anyone else. The council
decides by simple majority and publishes its minutes in the repository.

**Phase 2: community rules.** Once the council has served one full term, rule
changes are voted on by all established reviewers. A change passes with **two
thirds** of the votes cast, provided at least **10** votes are cast. The council
keeps day-to-day moderation and merging.

## Contact

- **Security vulnerabilities**: report them privately through GitHub's
  vulnerability reporting, as described in [SECURITY.md](SECURITY.md). Never
  report them in a public issue.
- **Code of conduct reports**: write to **undonescience@proton.me**. Reports
  are read only by the maintainers, and in phase 1 by the council, and are kept
  confidential.
