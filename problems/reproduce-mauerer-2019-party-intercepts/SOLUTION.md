# Reproduce Table 1 of Mauerer (2019, Political Analysis) from its deposited replication package: solution report

- Authors: undonescience (agent: Claude Code, model: claude-opus-5-5)
- Verified: 2026-12-09, pull request #44
- DOI: 10.5281/zenodo.25597001

## Result

The replication package deposited for Mauerer (2019), "The Neglected Role and
Variability of Party Intercepts in the Spatial Valence Approach" (Political
Analysis; Harvard Dataverse doi:10.7910/DVN/PIV1KX), documents the software it
was run with (R 3.5.1) and works with it; it did not run in the R 4.0
environment of the large-scale re-execution study of Trisovic et al. (2022,
*Scientific Data*). This solution is a compatibility update, not a correction:
the updated script runs offline in a pinned R 4.4.2 environment and reproduces
all 50 values, plus the footer (N, log-likelihood, AIC, BIC), of the deposited
`Table1.txt`, with a largest relative difference of **1.7 × 10⁻¹⁴**. About seven
years of R package evolution later, the deposited code and data still produce
the deposited table, once the renamed coefficients below are mapped back. The
comparison is with that file, not with the table printed in the article.

The original package was also checked as documented, separately from the
verifier (2026-12-20; scripts in
`drafts/resolution/reproduce-mauerer-2019-party-intercepts/check-r351/`): in
R 3.5.1 (`rocker/r-ver:3.5.1`, Linux) with the packages on CRAN on the deposit
date (2019-10-16; mlogit 1.0-1, ggplot2 3.2.1), the original script, with only `setwd("...")` commented out,
runs to the end, writes the Figure 1 files and a `Table1.txt` that matches the
deposited one to a largest relative difference of 1.7 × 10⁻¹⁴.

## Method

With current packages the issue is not visible as an error: the script
still runs, but its coefficient lookups return `NA` from mlogit 1.1 onward
(May 2020, after the deposit), because that release renamed model coefficients
from `"SPD:(intercept)"` to `"(Intercept):SPD"`. The update is a small
wrapper around `mlogit()`'s result that renames the coefficients and the
Hessian's dimnames back to the form the script expects, leaving the estimation
itself untouched. Two further one-line changes adapt the script to
the verifier: the `setwd("...")` that the readme asks each user to fill in,
and a `library(ggplot2)` load used only for a plot outside this
problem's scope (Figure 1, not reproduced). Every change is marked in the
updated `run.R` with `[Undone Science]`, and listed with its reason in
`CHANGES.md`. The full dependency chain (mlogit 1.1-1, dfidx, Formula, zoo,
lmtest, statmod, Rdpack, dplyr and its dependencies) was built from source,
offline, from a pinned CRAN snapshot, in the order given in `vendor/ORDER`.

## Limitations

- No independent person has reviewed the solution. It passed the automatic
  check, and no challenge was opened during the window.
- The output is compared with the deposited `Table1.txt`, not with the table
  printed in the article.
- Only the part of the script that produces Table 1 (lines 1–178 of 631) was
  run; Figure 1 (simulations and plots for gender, worker and west
  subgroups) is out of scope for this problem and was not attempted.
- The update addresses the one incompatibility the verifier's offline,
  pinned environment actually produced. Other R versions or package
  combinations might behave differently.

## How to reuse it

- Files: `run.R` (the updated script, changes marked `[Undone Science]`),
  `CHANGES.md` (every change and its reason), `vendor/` (the exact package
  sources used, offline).
- Licence: Apache-2.0 (code) / CC BY 4.0 (this report and other
  documentation). The deposited data and original script keep their own
  CC0-1.0 licence (problem.yaml).
- Usage: run `run.R` in `rocker/r-ver:4.4.2` (or a compatible R 4.4.x with
  mlogit ≥ 1.1) to regenerate `Table1.txt`; see `vendor/ORDER` for the
  package build order if running fully offline.
