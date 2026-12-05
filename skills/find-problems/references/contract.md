# Phase 5: contractability

The question: **can a machine decide, offline and in a few hours, whether a
submission really solves this?** Sketch the contract for each survivor before
Stop 1. Don't write code yet. Read
[docs/CONTRACTS.md](../../../docs/CONTRACTS.md) once before the first sketch.

## Pick the type

Only the enabled types in `contracts.enabled_types` of
[governance/parameters.yaml](../../../governance/parameters.yaml) are accepted.

| Kind of work | Usual type | The verifier… |
|---|---|---|
| Reproduce a published result | `reproducible-computation` | runs the submitted code on the deposited data and compares its output with the published numbers within a tolerance |
| Analyse open data | `reproducible-computation`, or `benchmark` if there is a right answer to predict | recomputes the answer, or scores predictions on data the submitter never sees |
| Build a tool or dataset | `artifact-tests` | runs acceptance tests shipped with the problem |

A `benchmark` needs hidden data held by the maintainers (`hidden_data`,
`custodian: maintainers`). That means talking to them first, so mention it at
Stop 1.

## The trap of analysis problems

For a reproduction, the published numbers are the reference: the verifier
compares against them. For an **analysis** or a **new tool**, nobody has the
answer yet. A verifier that recomputes the whole answer to compare against
**is** the solution: the proposer has solved the problem while writing the
contract. Ways out:

- **Synthetic cases with answers known by construction.** Small inputs where
  the right output can be worked out by hand or follows from the setup (one
  source, constant wind; a dataset generated with a known parameter).
- **Properties checked on inputs generated in `prepare`.** Symmetries,
  conservation, monotonicity, invariance: "rotating the input rotates the
  output", "doubling X doubles Y", "nothing upwind".
- **Independent published values** for part of the answer, where they exist.
- **A `benchmark`** with hidden data, when there is a true answer to predict.

The real-data result then comes with the solution as a deliverable, checked
by these tests and by reviewers, not by a full recomputation.

## The laziest submission

For every sketch, write down the cheapest thing that would pass, and how the
contract stops it. The project has met these:

- **Copying the published numbers.** In a reproduction the target values are
  public, so a script that prints them would pass a plain comparison. Defence:
  a **perturbation run**. A trusted `prepare` stage builds a changed copy of the
  data (for example, the last five respondents or the last five years removed),
  the verifier runs the submission again on it, and checks that the results
  follow the data. Hard-coded numbers do not.
- **Reading the answer from the problem directory.** The run stage can read
  `/problem`, so it can read the reference values too. Defence: the same
  perturbation run, whose expected values exist nowhere the submission can see
  them: the trusted judge works them out from the changed data itself. The judge
  reads `/work` as plain data only (CONTRACTS.md, "Stages").
- **Writing the verdict itself.** Submitted code that runs in the judge's
  container can forge `verdict.json`. Defence: a verifier that executes
  submitted code declares a separate `run` stage; never run it in the judge.
- **Passing the tests, not the specification.** Public acceptance tests can be
  special-cased. Defence: properties checked on inputs generated in `prepare`,
  and tests that cover the whole specification, not three examples.
- **A trivial answer that happens to be within tolerance.** Zero, the mean, an
  empty file. Defence: this is what the failing example must show is rejected.

If you cannot find a defence, the candidate is not contractable yet. Say so.

## Tolerance

- Start from the precision of the published numbers: values printed to three
  decimals give at most ±0.0005 of information, so ask for "within the printed
  precision" unless full-precision results are deposited.
- Widen only with evidence, and per value, not for the whole table: bootstrap
  quantities need tens of percent; non-converging fits need whatever spread the
  probe measures, plus margin. Write the reason next to each widened tolerance
  in the README.
- A tolerance wide enough to let a wrong method through is a defect. Ask: would
  the conclusion of the paper survive anything inside this tolerance?

## Failing example

A trivial submission the verifier must reject, **for the right reason**: the
unmodified original code that fails, an empty script, a script that prints the
published numbers (rejected by the perturbation run). The verdict's summary
should say why it failed.

## Score the sketch

Add to each candidate in `notes.md`:

```
Contract sketch:
- Type: ...
- Acceptance in one sentence: ...
- Laziest submission: ... -> stopped by ...
- Failing example: ...
- Tolerance: ... (why)
- Verifier image: <language image, e.g. python:3.12-slim or rocker/r-ver:4.4.2>
- Expected runtime in CI: ...
- Unknowns the probe must settle: ...
```

Then write the shortlist report (`screening.md`, §Shortlist report) and stop.
