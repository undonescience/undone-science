# Phase 3: screening

A funnel: cheap checks on every candidate, expensive ones only on survivors.
Keep at most 5 for phase 4. Record in `notes.md` why each one was dropped: a
dropped candidate with a reason is useful to the next person.

## Eliminating checks (any one drops the candidate)

**Rules of the project**

- [ ] **Personal data.** The data describes identifiable living people, or
  individual participants with enough detail to single them out (for example
  age bracket, gender, education and session timestamps together). Aggregate
  statistics from official bodies are fine. ([ETHICS.md](../../../ETHICS.md) §1)
- [ ] **Other exclusions** in ETHICS.md: dangerous dual use, individual medical
  or legal advice, persuasion of real people, unsupervised real-world actions,
  breaking a site's terms of service.
- [ ] **Licence.** Every input dataset must carry a licence in
  `data.allowed_licenses` of
  [governance/parameters.yaml](../../../governance/parameters.yaml). "Unclear",
  "contact the author", "non-commercial" (CC BY-NC) and "no derivatives" are
  not in the list. Read the licence on the deposit page itself, not in a
  third-party catalogue. A licence field that only links to a generic legal
  notice is not a licence: read the notice and map it to an SPDX identifier, or
  treat the licence as unclear.
- [ ] **Does not fit CI.** Verification must run on a standard GitHub-hosted
  runner: about 4 vCPU, 16 GB RAM, 14 GB disk, no network, at most 6 hours
  ([docs/CONTRACTS.md](../../../docs/CONTRACTS.md)). A GPU is not available.
- [ ] **Already done.** A published reproduction, replication or tool already
  exists (phase 4 checks this properly; drop now only the obvious ones).

**Verifiability**

- [ ] **Nothing to compare against.** A reproduction needs published numbers at
  useful precision: a table, a results file, a log. A deposit with only figures
  cannot be checked to a tolerance.
- [ ] **No precise question.** "Explore this dataset" is not a problem; "estimate
  X from these files, defined as Y" is.

## Warning signs (not eliminating, but say so and score lower)

These are lessons from the project's own first problems.

- **Randomness without a fixed seed**, or results that depend on an old package
  version's random-number generator: the numbers will never match exactly.
- **Bootstrap or simulation-based uncertainty.** Standard errors or p values
  from resampling can be checked only to a loose tolerance (tens of percent).
- **Optimisation that may not converge.** Maximum-likelihood fits, `optim`,
  mixed models. If the optimiser stops at its iteration limit, the third
  decimal can change between machines, and a tight tolerance becomes a lottery.
  One of the first seed problems needed a new comment window because of this.
- **Heavy or abandoned dependencies.** Packages removed from CRAN or PyPI,
  system libraries, licensed software (Stata, MATLAB). They can often be
  replaced, but that is work, and it must be done in the probe.
- **Large data** (more than a few GB): slow to download in every CI run.
- **Nothing observed to validate against.** If no measurement exists of the
  thing the problem is about (only a model, or an index built from proxies),
  the result is a modelled estimate. It can still be useful, but say so plainly
  and score usefulness lower.
- **Old data for a present-day decision.** Reproductions do not care how old
  their data is. An analysis meant to guide decisions today does: if the open
  data stop years ago, check whether newer data are published. If not, the
  result can still be useful as a tool that works on future data, or as a
  historical record, and the problem statement must say which.
- **Value is marginal.** If you cannot name who would use the result, the
  candidate is weak, whatever its other merits.

## Already screened

Do not screen these again unless something changed (a new licence, a new
version of the deposit), and say what changed. Dataverse IDs are
`doi:10.7910/DVN/<ID>`.

| Candidate | Outcome | Why |
|---|---|---|
| LBUXPQ, RZPNLY, 4R6NEQ, L55JBL (Dataverse) | dropped | individual-level data about people |
| IS2KTU, SWORPS (Dataverse) | dropped | licence not clearly in the allowed list |
| AOY452 (Dataverse) | dropped | results depend on randomness in an old package version |
| X6TKOO, VZSO5S (Dataverse) | dropped | only figures, no numbers to compare against |
| BFLOTT (Dataverse) | dropped | bootstrap standard errors (loose tolerance only), participant-level lab data, marginal value |
| Hong and Page (2004), diversity trumps ability | dropped | already replicated (Wallrich, 2022) |
| GABNI | dropped | a ReScience C reproduction was already under review |

If you screened a candidate seriously and dropped it, propose a line for this
table in a separate small pull request. A proposal pull request must change
nothing outside `proposals/<id>/`, so it cannot carry the line.

## Shortlist report (Stop 1)

After phases 4 and 5, write this report for the human, in their language, and
save it in the scratch directory as `shortlist.md`.

For each survivor, best first:

1. **The problem in two plain sentences**, and who would use the result.
2. **Source**: links to the primary source and the data.
3. **Prior art**: where you searched and what you found (from `prior-art.md`).
4. **Sketched contract**: type, what the verifier would check, the failing
   example, the laziest submission you could think of and why it would fail
   (from `contract.md`).
5. **Scores** (1–5, with one line each): usefulness, verifiability, risk that it
   is already done (5 = low risk), effort to build the verifier (5 = little),
   fit with the human's skills and machine.
6. **Open risks**: what the probe must answer.
7. **Checked / read / judgement**, kept apart.
8. **Pages you could not read**, with their links, so the human can open them.

Then the dropped candidates, one line each with the reason.

End with the options:

- **Build the proposal** for one candidate (phases 6–8). Say how long and what
  it needs (Docker, disk, language).
- **Write a suggestion** instead: draft the issue text (what, why, who it helps,
  sources) for the human to post with the suggestion form. Good when the
  problem is clear but the verifier is beyond their skills or time.
- **Stop.** Nothing was good enough. Say what would change that.

Wait for the human's choice.
