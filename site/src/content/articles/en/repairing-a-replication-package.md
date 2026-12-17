---
title: "The script ran, but the estimates came out as NA: repairing a replication package"
description: "A 2019 analysis, run again in R 4.4.2. One renamed coefficient turned results into NA without any error. Please review the fix."
date: 2026-12-17
---

Many journals ask authors to deposit their data and code so that others can
check the results. Code ages, though. In 2022,
[Trisovic and colleagues](https://doi.org/10.1038/s41597-022-01143-6) re-ran
the R files of more than 2,000 replication packages on Harvard Dataverse, and
74% of the files failed.

One of them belongs to Ingrid Mauerer's 2019 article in *Political Analysis*,
"The Neglected Role and Variability of Party Intercepts in the Spatial Valence
Approach" ([data and code](https://doi.org/10.7910/DVN/PIV1KX), CC0). I turned
getting it to run again into a problem on Undone Science, a small, new project
that I maintain. The solution is also mine, written with an AI agent (Claude
Code).

## What broke

The 2022 run stopped at `could not find function 'mlogit'`, and the script
also points to a placeholder folder, `setwd("...")`. Both are easy to see and
easy to fix.

The third problem is not. Since version 1.1, the `mlogit` package names the
intercepts `(Intercept):SPD` instead of `SPD:(intercept)`. The script still
asks for the old name:

```r
coef(InterceptC)["SPD:(intercept)"]   # now returns NA
```

R raises no error. The script finishes and writes its table, with `NA` where
the intercepts and standard errors should be.

## The fix

The repaired script wraps `mlogit()` so that the fitted models carry the old
names again. The model, the data and the estimation are untouched. It also
comments out `setwd` and a plotting library.

With that, in R 4.4.2 and `mlogit` 1.1-1, it regenerates the deposited
`Table1.txt`: the largest relative difference is about 2 × 10⁻¹⁴, which is
rounding noise. The verifier also removes the last five respondents and runs it
again, to check that the numbers are computed from the data and not copied.

## What this does not show

- It compares with the table file the author deposited, not with the printed
  article.
- It does not reproduce Figure 1: the script stops after Table 1.
- It says nothing about whether the model or its interpretation is right. It
  shows that the deposited code and data still give the deposited numbers.

## Please review it

Read the
[changes](https://github.com/undonescience/undone-science/blob/main/solutions/reproduce-mauerer-2019-party-intercepts/undonescience-20261201/CHANGES.md)
and the
[repaired script](https://github.com/undonescience/undone-science/blob/main/solutions/reproduce-mauerer-2019-party-intercepts/undonescience-20261201/run.R).
If you think a change goes further than it should, or something is wrong,
[open an issue](https://github.com/undonescience/undone-science/issues/new).
You need a free GitHub account.

Separately, the formal challenge window is open until **23 December**. It only
accepts four grounds (for example, that the solution cheats the verifier or
cannot be reproduced) and has
[its own rules](https://github.com/undonescience/undone-science/blob/main/GOVERNANCE.md#challenges).
