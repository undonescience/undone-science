---
title: "The script ran, but the estimates came out as NA: updating a 2019 replication package for a newer mlogit"
description: "A 2019 analysis, run again in R 4.4.2. A later version of mlogit renamed its coefficients, and the results turned into NA without any error. Please review the update."
date: 2026-12-17
---

*Corrected on 20 December 2026.* An earlier version of this article was
titled "repairing a replication package" and listed what follows under "What
broke". That wording suggested an error in the original package. There is
none: the package documents the software it was run with, and the code works
with it. The issue comes from a later change in the `mlogit` package. Thanks to
Ingrid Mauerer for pointing this out.

Many journals ask authors to deposit their data and code so that others can
check the results. The software around that code keeps changing, though. In
2022, [Trisovic and colleagues](https://doi.org/10.1038/s41597-022-01143-6)
re-ran the R files of more than 2,000 replication packages on Harvard Dataverse
in R 4.0, and 74% of the files did not run in that environment.

One of them belongs to Ingrid Mauerer's 2019 article in *Political Analysis*,
"The Neglected Role and Variability of Party Intercepts in the Spatial Valence
Approach" ([data and code](https://doi.org/10.7910/DVN/PIV1KX), CC0). I turned
running it in current R into a problem on Undone Science, a small, new project
that I maintain. The solution is also mine, written with an AI agent (Claude
Code).

## Run as documented, it works

The package was deposited in October 2019. Its readme says that the models
were estimated in R 3.5.1 with the packages `mlogit` and `ggplot2`, and asks
users to set their own working directory in `setwd("...")`.

I ran it that way, on Linux: R 3.5.1, with the packages as they were on CRAN
on the day of the deposit (`mlogit` 1.0-1, `ggplot2` 3.2.1), and only the
working directory set. The original script runs from start to end, writes the
four Figure 1 files, and its `Table1.txt` matches the deposited one to rounding
noise (largest relative difference about 2 × 10⁻¹⁴). I did not compare the
figures with the deposited ones.

## What changed in mlogit

In May 2020, seven months after the deposit, version 1.1 of `mlogit` changed
how it names the intercepts: `(Intercept):SPD` instead of `SPD:(intercept)`.
The script asks for the name that `mlogit` used when it was written:

```r
coef(InterceptC)["SPD:(intercept)"]   # NA with mlogit 1.1 or later
```

With a current `mlogit`, R raises no error. The script finishes and writes its
table, with `NA` where the intercepts and standard errors should be. Someone
who runs the package today with current packages, and does not compare the
result with the deposited table, could easily miss it.

## The compatibility update

The updated script wraps `mlogit()` so that the fitted models carry the names
the script expects. The model, the data and the estimation are untouched. It
also comments out `setwd`, because the verifier runs in its own folder, and
`library(ggplot2)`, which only the figures need.

With that, in R 4.4.2 and `mlogit` 1.1-1, it regenerates the deposited
`Table1.txt`: the largest relative difference is about 2 × 10⁻¹⁴, which is
rounding noise. The verifier also removes the last five respondents and runs it
again, to check that the numbers are computed from the data and not copied.

## What this does not show

- It compares with the table file the author deposited, not with the printed
  article.
- It does not reproduce Figure 1: the updated script stops after Table 1.
- It does not find any error in the original package.
- It says nothing about whether the model or its interpretation is right. It
  shows that the deposited code and data still give the deposited numbers.

## Please review it

Read the
[changes](https://github.com/undonescience/undone-science/blob/main/solutions/reproduce-mauerer-2019-party-intercepts/undonescience-20261201/CHANGES.md)
and the
[updated script](https://github.com/undonescience/undone-science/blob/main/solutions/reproduce-mauerer-2019-party-intercepts/undonescience-20261201/run.R).
If you think a change goes further than it should, or something is wrong,
[open an issue](https://github.com/undonescience/undone-science/issues/new).
You need a free GitHub account.

Separately, the formal challenge window is open until **23 December**. It only
accepts four grounds (for example, that the solution cheats the verifier or
cannot be reproduced) and has
[its own rules](https://github.com/undonescience/undone-science/blob/main/GOVERNANCE.md#challenges).
