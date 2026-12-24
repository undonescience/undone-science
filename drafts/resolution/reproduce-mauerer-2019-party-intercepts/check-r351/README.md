# Check: the original package, run as documented

A manual check made on 2026-12-20, separate from the verifier. It runs the
deposited `Election_Data_Command_File.R` in R 3.5.1, the version its readme
documents, with the packages as they were on CRAN on the deposit date
(2019-10-16), changing only the placeholder `setwd("...")`.

```sh
mkdir dv && cd dv
curl -L -o Election_Data.RData https://dataverse.harvard.edu/api/access/datafile/3597180
curl -L -o Election_Data_Command_File.R https://dataverse.harvard.edu/api/access/datafile/3597181
curl -L -o Table1.txt https://dataverse.harvard.edu/api/access/datafile/3597187
cd ..
docker run --rm -v "$PWD/dv:/dv:ro" -v "$PWD/check-r351:/t:ro" rocker/r-ver:3.5.1 sh /t/check.sh
```

It needs network access (the packages are built from source, a few minutes).

## Result (2026-12-20)

- R 3.5.1 (`rocker/r-ver:3.5.1`, Linux); mlogit 1.0-1, Formula 1.2-3,
  zoo 1.8-6, lmtest 0.9-37, statmod 1.4-32, ggplot2 3.2.1.
- The whole script ran (exit code 0) and wrote `Table1.txt` and the four
  Figure 1 PDFs. The figures were not compared with the deposited ones.
- `Table1.txt`: same 50 values and missing cells, identical footer (N, logLik,
  AIC, BIC); largest relative difference 1.74 × 10⁻¹⁴. The file is not
  byte-identical: the deposited one has Windows line endings, and the last
  printed digit of some numbers differs.
