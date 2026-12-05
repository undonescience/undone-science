# Phases 6–8: probe, build, check

Start only after the human picked a candidate at Stop 1 and confirmed they want
the full proposal. Docker must be running. Read
[CONTRIBUTING.md](../../../CONTRIBUTING.md#proposing-a-problem) and
[docs/CONTRACTS.md](../../../docs/CONTRACTS.md) (all of it, including "Stages")
before writing any verifier code. Those documents win if this file disagrees
with them.

## Probe

Goal: show, before investing in the write-up, that **a real solution exists and
a draft verifier can tell it apart from a fake one**.

1. **Branch and skeleton.** In the clone:
   ```
   git switch main && git pull
   git switch -c propose-<id>
   undone propose <id>            # copies templates/problem/ to proposals/<id>/
   ```
   The `<id>` is a short kebab-case slug; reproductions usually start with
   `reproduce-<author>-<year>-`.
2. **Data.** Fill the `data` block (URL, licence, citation), download each file
   into the scratch `downloads/<id>/` directory, and record its SHA-256. Then
   check that the project's own fetcher agrees:
   ```
   python tools/fetch_data.py proposals/<id> --dest ../undone-scratch/<…>/data
   ```
3. **Draft verifier.** Write the stages your sketch needs in
   `proposals/<id>/verifier/`. Copy the structure of the closest existing
   problem in `proposals/` or `problems/` (an R reproduction with a perturbation
   run, a Python reproduction, a benchmark) rather than inventing one.
4. **Probe solution.** In the scratch directory, not in the clone, write a
   **faithful** solution: for a reproduction, the smallest honest repair of the
   original code; for an analysis or a tool, a real implementation. Never a
   shortcut that only satisfies your own draft verifier. Running the original
   authors' code counts as running third-party code: only inside the sandbox.
5. **Run both** in the sandbox:
   ```
   python tools/run_verifier.py proposals/<id> ../undone-scratch/<…>/probe-solution \
       --data ../undone-scratch/<…>/data --engine docker --expect pass
   python tools/run_verifier.py proposals/<id> proposals/<id>/examples/failing \
       --data ../undone-scratch/<…>/data --engine docker --expect fail
   ```
6. **GO or NO-GO.** If the probe solution cannot pass without loosening the
   contract until it means little, or the unknowns from phase 5 came out badly,
   stop and report to the human: what you tried, what failed, and whether a
   narrower problem or a suggestion still makes sense. A careful NO-GO is a good
   result; add it to `notes.md`.

The probe solution **stays private**: it is not part of the proposal. The
problem is for the community. If the human later wants to submit it after
admission, they may; it will be labelled `proposer-solution`
([GOVERNANCE.md](../../../GOVERNANCE.md#conflicts-of-interest)).

## Build

Complete `proposals/<id>/`, following the template's comments and
`schema/problem.schema.json`:

- **problem.yaml**
  - `statement`: what must be done, precise enough that two people would build
    the same thing.
  - `why_it_matters`: who benefits and how, with a `public_channel` where the
    result can be announced (a forum, an issue tracker, a mailing list). Never a
    personal email address.
  - `prior_art`: from phase 4, including `not_solved_evidence` with where you
    searched.
  - `contract`: type, acceptance in words, verifier with its stages and
    timeouts, failing example, tolerance.
  - `verifier.image` pinned by digest:
    ```
    docker pull <image>:<tag>
    docker inspect --format "{{index .RepoDigests 0}}" <image>:<tag>
    ```
  - `ethics`: every field true only if it really is; use `notes` for anything a
    reviewer should know.
  - `proposer`: the human's GitHub handle. `difficulty: null` (reviewers set
    it).
- **README.md**: what a solver must deliver, the acceptance checks as a table
  with every tolerance and the reason for each wider one, the perturbation run
  if there is one, what to do if it cannot be reproduced, licence notes. The
  existing proposals are the model.
- **examples/failing/**: the failing example from phase 5.

Then:

```
python tools/validate_problem.py proposals/<id>
undone self-test proposals/<id>          # in the Docker sandbox
```

## Check

Do all four, and write the results in the scratch directory as `checks.md`.

1. **Stability.** Run the probe solution through the verifier at least three
   times. For anything numerical, look for hidden instability: check optimiser
   convergence codes, move starting values by a tiny amount, and record the
   spread of each compared value. Every tolerance must cover the observed spread
   with a clear margin. A value that is unstable beyond any meaningful tolerance
   is dropped from the comparison, with the reason in the README. One of the
   project's first problems passed on one machine and failed on GitHub's runners
   for exactly this reason.
2. **Time and size.** Record the wall-clock time of each stage. Set each
   `timeout_minutes` to about two to three times the observed time, within the
   6-hour limit. Check the data download size.
3. **Fakes.** Build, in the scratch directory, the lazy submissions from phase 5
   (at least "print the published numbers" for a reproduction) and confirm the
   verifier rejects each one, for the right reason.
4. **Adversarial review.** Review the whole proposal as a hostile reviewer
   would, ideally with a separate subagent of at least your strength that has
   not seen your reasoning. It answers:
   - What is the laziest submission that would pass? Try it.
   - Does the failing example fail for the right reason?
   - Would anything inside the tolerances change the paper's conclusion?
   - Can the run stage reach anything it should not (references, the verdict)?
   - Are licences, hashes, the image digest and the citation correct?
   - Is the statement unambiguous? Would two solvers build the same thing?
   - Is it really not done? Repeat one prior-art search with new words.
   - Does it pass ETHICS.md, honestly?

   Fix what it finds, rerun the self-test and the probe, and record what changed.

## Proposal report (Stop 2)

Write for the human, in their language:

1. What the problem is and who it helps, in two sentences.
2. **Checked**: validation, self-test, probe passes (n runs, spread), fakes
   rejected, runtimes, with the commands to rerun them.
3. **Read**: the sources the statement and prior art rely on.
4. **Judgement**: what rests on your reasoning only, and the open risks.
5. What happens next: the pull request is opened by the proposer, from their
   account, and changes nothing outside `proposals/<id>/`. It needs approvals
   from established reviewers and a 7-day comment window
   ([GOVERNANCE.md](../../../GOVERNANCE.md#admitting-a-problem)). Once admitted, the statement and
   contract are frozen, so this is the last moment to change them freely.
6. A draft pull-request title and body, in English. If the problem came from a
   suggestion, link the issue.

Then wait. Open the pull request only if the human tells you to, and then only
as they say.
