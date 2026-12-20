# Changes to the original script

**Original.** `Election_Data_Command_File.R` from
[doi:10.7910/DVN/PIV1KX](https://doi.org/10.7910/DVN/PIV1KX). It is 631 lines
long and was run by the author in R 3.5.1 on Windows. It was deposited in
October 2019, when the current `mlogit` was 1.0-1, and it is correct for that
software: run that way, it reproduces the deposited table (see the solution
report). Nothing below corrects an error in it. The changes let it run with
R 4.4.2 and `mlogit` 1.1-1, which came later.

**Updated.** `run.R` contains lines 1–178 of the original: everything up to
and including the writing of `Table1.txt`. Every change is marked in the code
with `[Undone Science]`.

| # | Change | Reason |
|---|---|---|
| 1 | `setwd("...")` commented out | The readme asks each user to set their own folder here; the verifier runs the script in its working directory. |
| 2 | `library(ggplot2)` commented out | Only needed for Figure 1, which is outside the scope of the problem. |
| 3 | A wrapper around `mlogit()` that renames coefficients and Hessian dimnames from `(Intercept):SPD` back to `SPD:(intercept)` | **API change in mlogit 1.1 (May 2020), after the deposit.** The script looks up `coef(m)["SPD:(intercept)"]`, the name mlogit used when it was written; with mlogit ≥ 1.1 that returns `NA`. The script still runs, but writes a table full of `NA`, with no error. Estimation is untouched. |
| 4 | Lines 179–631 not run | The Figure 1 code (simulations and plots for gender, worker and west). |

## Result

The repaired script reproduces all 50 values and the footer (N, logLik, AIC, BIC)
of the deposited `Table1.txt`. The largest relative difference is
**1.7 × 10⁻¹⁴**. It also behaves correctly when the verifier removes the last
5 respondents: N becomes 710, sample shares follow the data and the estimates
change.

This means the deposited code and data still produce the deposited table, about
seven years of package evolution later, once the renamed coefficients are mapped
back. The comparison is with that file, not with the table printed in the article.

## Environment

- **R**: 4.4.2, the `rocker/r-ver:4.4.2` image pinned by digest. Its CRAN
  snapshot is P3M 2025-02-27.
- **Packages**: built from source, offline, in the order given in
  `vendor/ORDER`:
  - mlogit 1.1-1 and dfidx 0.1-0;
  - Formula 1.2-5, zoo 1.8-13, lmtest 0.9-40, statmod 1.5.0;
  - Rdpack 2.6.2 and rbibutils 2.3;
  - dplyr 1.1.4, plus its dependencies cli, generics, glue, rlang, lifecycle,
    magrittr, utf8, vctrs, pillar, R6, fansi, pkgconfig, tibble, withr and
    tidyselect.

  All are from the same snapshot.
- **Running time**: about 80 s inside the verifier, mostly compiling the
  vendored packages.

## Running the original package with current packages

The original package runs as deposited with the software it documents. To run
it with `mlogit` 1.1 or later, either install an `mlogit` older than 1.1 or
look the intercepts up by their new names. Without one of these, nothing
fails: the table is written, but its intercepts and standard errors are `NA`.
