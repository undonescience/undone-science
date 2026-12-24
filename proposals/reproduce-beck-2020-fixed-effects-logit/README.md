# Reproduce Table 1 of Beck (2020) in R

**Paper.** Beck, N. (2020). *Estimating Grouped Data Models with a
Binary-Dependent Variable and Fixed Effects via a Logit versus a Linear
Probability Model: The Impact of Dropped Units.* Political Analysis 28(1),
139-145. [doi:10.1017/pan.2019.20](https://doi.org/10.1017/pan.2019.20)

**Replication package.** [doi:10.7910/DVN/SVAONZ](https://doi.org/10.7910/DVN/SVAONZ),
CC0. The data are a subset of Besley and Reynal-Querol (2011): for each
country and year, whether the leader had a university degree (`graduate`),
`Democracy` and `logGDPcapita`.

## Background

- **Table 1** is produced by a Stata do-file, `beck_table_1.do`, so checking it
  needs a commercial licence. Its deposited result is copied here as
  [`reference/beck_table_1.txt`](reference/beck_table_1.txt).
- **Footnote 5** compares with R, in `fn_5.R`. In
  [Trisovic et al. (2022)](https://doi.org/10.1038/s41597-022-01143-6) that
  script failed in R 4.0 with *could not find function 'bife'*. Its deposited
  output is [`reference/fn_5.txt`](reference/fn_5.txt).

## Task

1. **Recompute Table 1 in R**, following the do-file: models with country
   fixed effects, standard errors clustered by country.

   | Row | Model | Sample |
   |---|---|---|
   | `LpmFE(All)` | linear probability model | all observations |
   | `LpmFE(NotAllZero)` | linear probability model | the observations the logit uses |
   | `LogitFE` | logit, plus the average marginal effect of `Democracy` | the observations the logit uses |
   | `LpmFE(AllZero)` | linear probability model | the observations the logit drops |

   Stata and R apply different small-sample corrections. Find the ones that
   reproduce the published numbers and say which they are.
2. **Repair `fn_5.R`** so that it runs today and reports the fixed-effects
   logit estimates. Change as little as possible.

- **Environment.** The verifier uses `rocker/r-ver:4.4.2`, which has R 4.4.2
  with compilers and the recommended packages (including `foreign`), and **no
  network**.
- **Packages.** Ship every other package you need (for example `bife` and its
  dependencies) as **source tarballs** in `vendor/`, with their installation
  order in `vendor/ORDER`, one file name per line. Take them from the CRAN
  snapshot the image is pinned to,
  `https://p3m.dev/cran/__linux__/noble/2025-02-27`, or from the CRAN
  archive, and say which versions you used.
- **No shortcuts.** The numbers must be computed from `besley.dta`, not copied
  from the reference files.

## What a solution looks like

```
solution.yaml
run.R          reads the deposited files from the working directory and
               writes table1.csv and footnote5.csv there
vendor/        source tarballs + ORDER (omit if you need no extra package)
CHANGES.md     the choices made for Table 1, every change to fn_5.R with its
               reason, and the package versions used
```

`table1.csv`, with these columns and row names. Leave `AME` and `se_AME` empty
or `NA` except for `LogitFE`:

```
model,b,se,N,AME,se_AME
LpmFE(All),...
LpmFE(NotAllZero),...
LogitFE,...
LpmFE(AllZero),...
```

`footnote5.csv`, the uncorrected structural parameters of the `bife` model and
their standard errors:

```
term,estimate,se
Democracy,...
logGDPcapita,...
```

Write the values with full precision. The verifier compares them with the
published precision:

- `table1.csv`: within `0.0005`, and `N` exactly;
- `footnote5.csv`: within `0.0001`, one unit of the last printed decimal, since
  current `bife` versions stop iterating at a slightly different point.

It then runs `run.R` a second time with some countries removed from
`besley.dta`. The results must follow the data.

## If it cannot be reproduced

If a number cannot be matched with a faithful implementation, that is a useful
result. Document it on the board as `DEAD END:` notes and in a report (which
values differ, by how much, and why), and discuss it with the maintainers
before giving up.

## Licence notes

The deposited data and code are CC0. Vendored packages keep their own
licences: include them unchanged.
