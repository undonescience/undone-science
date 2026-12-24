# Universal versus selective ultrasound screening and late hip dysplasia

**Paper.** Kuitunen I, Uimonen MM, Haapanen M, Sund R, Helenius I, Ponkilainen VT.
*Incidence of Neonatal Developmental Dysplasia of the Hip and Late Detection Rates Based on
Screening Strategy: A Systematic Review and Meta-analysis.* JAMA Network Open 2022;5(8):e2227638.
[doi:10.1001/jamanetworkopen.2022.27638](https://doi.org/10.1001/jamanetworkopen.2022.27638), CC BY 4.0.

## Background

In developmental dysplasia of the hip (DDH) the hip joint does not form properly. Found in the
first weeks, it is usually treated with a harness. Found late, it more often needs surgery.
Newborns can be examined by hand only (clinical screening), or also with ultrasound: for babies
at risk (selective) or for every baby (universal). Countries disagree on which to use.

The paper pooled 76 studies and gives 12 incidences, for four outcomes and three strategies. For
late detection it found 0.5 per 1000 newborns with clinical screening, 0.6 with selective and
0.2 with universal. Two things are missing:

1. **No estimate of the difference.** The paper compares strategies by whether their 95 % confidence
   intervals overlap. Overlapping intervals do not show that there is no difference.
2. **Some rows do not match their sources.** We compared the 43 late-detection rows with the
   abstracts or full texts of the cited studies, as far as we could read them. Four rows need
   correcting, and three more do not count children who were missed by screening.

## Task

Write a program that fits the model below to any table of study counts, and apply it to three
versions of the data. Then say in a report how the comparison between universal and selective
screening changes from one version to another.

**Input.** The verifier puts `input.csv` in the working directory, with the columns `dataset`,
`outcome`, `strategy`, `ref`, `events` and `total`, one row per study. Do not assume the dataset
names or the number of studies.

| Dataset | Contents |
|---|---|
| `published` | the four outcomes (`early`, `nonoperative`, `late`, `operative`) as printed in Figures 1, 3, 4 and 5 |
| `corrected` | `late` only, with the four corrections marked `corrected` in [inputs/corrections.csv](inputs/corrections.csv) |
| `strict` | `late` only, `corrected` without the three studies marked `strict` |
| `g1` to `g6` | `late` only, for `selective` and `universal`: simulated counts, new at each verification |

To build the three real versions yourself, call `build_scenarios()` in
[verifier/build_inputs.R](verifier/build_inputs.R).

**Model**, for each dataset, outcome and strategy:

- events<sub>i</sub> ~ Binomial(total<sub>i</sub>, p<sub>i</sub>), logit(p<sub>i</sub>) = μ + u<sub>i</sub>,
  u<sub>i</sub> ~ Normal(0, τ²).
- Estimate μ and τ by maximum likelihood (not REML).
- **Integrate accurately**: adaptive Gauss-Hermite quadrature with 25 or more nodes, or an
  equivalent method. The Laplace approximation (one node) is not always close enough.
- The standard error of μ comes from the inverse of the observed information of both parameters,
  μ and the one for τ. The interval is μ ± 1.96 standard errors.
- The pooled incidence is 1000 × the inverse logit of μ, as in the paper. It describes a study in
  the middle of the distribution (u = 0). It is not the average incidence over all studies, which
  is higher when τ is large. Say so in the report.

**Comparison**, for the `late` outcome of each dataset:

- log odds ratio = μ<sub>universal</sub> − μ<sub>selective</sub>, from the two separate fits.
- Its standard error is the square root of the sum of the two squared standard errors.
- The p value comes from a likelihood-ratio test: two separate μ against one common μ, with a
  separate τ for each strategy in both cases, and a chi-square distribution with 1 degree of freedom.

## What a solution looks like

```
solution.yaml
run.R          reads input.csv and writes the two files below, in the working directory
REPORT.md      the results on the three real versions, with the table below, and what they show
vendor/        optional: R packages as source tarballs, with their order in vendor/ORDER
```

- `pooled.csv`: `dataset`, `outcome`, `strategy`, `per1000`, `ci_low`, `ci_high`. The last three
  are 1000 × the inverse logit of μ and of its limits.
- `contrast.csv`: `dataset`, `odds_ratio`, `ci_low`, `ci_high`, `p_lrt`. One row per dataset.

Write at least six significant digits. Extra columns and rows are ignored. The environment is
`rocker/r-ver:4.4.2` (R 4.4.2 with compilers and the recommended packages) with **no network**.

The verifier's own implementation is public, in [verifier/glmm.R](verifier/glmm.R). **Write
yours independently**, for example with `metafor` or `lme4`: a copy would pass, but it would
confirm nothing. Say in the report which software you used.

**The report** must contain this table, with your values to at least three significant digits:

```
| dataset | odds_ratio | ci_low | ci_high | p_lrt |
|---|---|---|---|---|
| published | ... | ... | ... | ... |
| corrected | ... | ... | ... | ... |
| strict | ... | ... | ... | ... |
```

The verifier checks those three rows and nothing else in the report. For the readers, it should
also cover:

- which correction matters most, applying them one at a time;
- which of the 12 published values you reproduce as printed;
- the limits: these are mostly observational studies from different countries and decades, and
  their definitions of "late" differ. The odds ratio compares two groups of studies. It does not
  show that one strategy causes fewer late cases.

## Acceptance checks

The verifier recomputes every value from the same `input.csv`. It checks the six simulated
datasets first, and the real ones only if those pass.

| Values | Tolerance |
|---|---|
| `per1000`, `ci_low` and `ci_high` in `pooled.csv`, and `odds_ratio` | within 0.05 on the log-odds scale (about 5 % of the value) |
| `ci_low` and `ci_high` in `contrast.csv` | within 0.10 on the log scale (about 10 %) |
| `p_lrt` | within 0.01 |
| the three rows of the table in `REPORT.md` | as above, plus 0.01 for rounding |

- **Why these tolerances.** They cover the difference between correct programs with a wide margin.
  In 80 simulated datasets built to be hard, `lme4` with 25 nodes and the verifier differed by at
  most 0.0007 in μ and 0.0055 in the limits. With the Laplace approximation, 13 of the 80 fell
  outside the 0.05. The limits of the odds ratio add the errors of two fits.
- **Check your standard errors.** In one of those 80 datasets, `lme4` with 7 nodes (the default in
  `metafor`) gave a standard error of 0.02 where the correct value was 0.55. Direct numerical
  integration agreed with the verifier.
- **No interval when τ < 0.1.** With almost no variation between studies, the standard error
  depends on details of the software. In that case only the estimate is compared, and the
  interval may be left empty. The same happens if the verifier cannot compute a standard error,
  which did not occur in the 80 simulated datasets.
- **The simulated datasets** stop a submission that prints known numbers.
- **Time limits.** `run.R` has 60 minutes. The run stage as a whole, which also installs the
  packages in `vendor/`, has 120. The verifier's own calculation has 20.
- **The published values are not a condition.** The verifier only reports how many of the 12 your
  program gives as printed. The paper does not state every option it used, so requiring them
  could make the problem impossible.

A p value close to 0.05 must not be read as a yes or a no. Report the interval.

## Where the data come from

**Transcription.** [inputs/studies.csv](inputs/studies.csv) was copied by hand from the figures,
which are the problem's data files. We recalculated the incidence and interval of every row, and
the 12 group totals, and compared them with the printed ones. All match except two misprints:

- Tong, early detection: the figure prints a total of 31 055. Its interval and the group total
  need 31 005, which is what we use.
- Goss, nonoperative treatment: the figure prints 9.4 per 1000. Its counts give 19.4. We use the
  counts.

[inputs/published_pooled.csv](inputs/published_pooled.csv) has the 12 published estimates, from
the figures.

**Corrections.** Each one is in [inputs/corrections.csv](inputs/corrections.csv) with its source
and a literal quotation.

| Version | Study (reference) | Change | Reason |
|---|---|---|---|
| `corrected` | Güler (36) | removed | Universal screening listed as selective. The 39 are hips given a harness, not late cases. |
| `corrected` | Gyurkovits (37) | selective → universal | The abstract says "universal hip screening". |
| `corrected` | Maxwell (85) | 154 → 140 | 154 counts hips; 140 counts children. |
| `corrected` | Treiber 2021 (23) | events → 2 | 0.09 per 1000 of 21 676 newborns. |
| `strict` | Geertsema (40) | removed | Found at the ultrasound scheduled at 3 months. |
| `strict` | Riboni (74) | removed | Found at the examination scheduled at 3 months. |
| `strict` | Treiber 2008 (22) | removed | The 19 are operated children; the abstract gives no late count. |

**Treat `corrected` and `strict` as sensitivity scenarios**, not as a confirmed clean dataset.
The corrections rest on one reading of the sources, made with an AI assistant (Claude), and no
program checks them. If you think one is wrong, say so on the board or in your report, and keep
the three versions as they are.

**Doubts left as published**, because we could not settle them from what we could read:

- Studer: the abstract gives 0.77 per 1000; the figure's counts give 0.97.
- Den: the study defines late as one year or more and gives 273; we could not trace the 480.
- Kural: the text says no late case, but one child was diagnosed at 4 months; the figure has 1.
- Boere-Boonekamp: listed as universal; the abstract suggests clinical screening. We could not
  read the full text. It has the highest rate of the universal group, so it may matter.
- Donnelly, Schams and Cervone de Martino: the late count could not be confirmed.
- Gyurkovits: we moved it to universal, but the abstract gives no late count, so its 0 is not
  confirmed.
- Moosa and Barik: no abstract could be found.

**Populations counted more than once.** The model treats the studies as independent, but some
overlap. We left them in all three versions, so discuss them in the report:

- Broadhurst (selective) covers all of England from 1990 to 2016. The other English studies are
  probably part of it: Clarke, Paton, Talbot, Woodacre and perhaps Bache, which is universal.
- Paton (births from 1992 to 2002) and Talbot (1997 to 2011) share an author and probably a region.
- Yiv, Sharpe and Azzopardi (clinical) are all from South Australia, with overlapping years. They
  do not enter the comparison of universal with selective screening.

Broadhurst has another doubt: its total, 589 062, is close to the births of a single year in
England, not of 26. Its rate, 1.28 per 1000, does match the abstract.

Only the late-detection rows were checked against their sources, so the other three outcomes are
analysed as published only.

## Compared with

- **Outside the project:** the 12 published estimates (reported, not required), and three
  meta-analyses with other studies: [Laborie et al. 2023](https://pmc.ncbi.nlm.nih.gov/articles/PMC10497659/),
  [Cheok et al. 2023](https://doi.org/10.1302/0301-620x.105b2.bjj-2022-0896.r1) and
  [Miller et al. 2026](https://doi.org/10.2106/jbjs.rvw.26.00126).
- **The verifier's implementation** was compared with `lme4`, through `metafor`, on simulated
  counts only.
- **The result was not known when this was written.** The proposer already had a program that does
  the whole analysis, written to test the verifier. It had been run on simulated counts only,
  never on the real ones. So we do not know what the comparison shows, or how many published
  values can be reproduced.

## If it cannot be solved

If a correct program disagrees with the verifier on some dataset, show it with a second
independent implementation, on the board as a `DEAD END:` note or in a report. Discuss it with the
maintainers.

This problem is about how strong one body of evidence is. It gives no advice about any child.

## Licence notes

The figures and the tables copied from them are CC BY 4.0: cite Kuitunen et al. 2022. The
quotations in `corrections.csv` are short and name their source. Vendored packages keep their own
licences.
