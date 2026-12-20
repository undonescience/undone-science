#!/bin/sh
# Runs the deposited script as documented: R 3.5.1, packages from the CRAN
# snapshot of the deposit date, only setwd("...") commented out.
# Mounts: /dv = folder with the three deposited files (see README.md),
#         /t  = this folder.
set -e
R --version | head -1
Rscript -e 'options(repos=c(CRAN="https://packagemanager.posit.co/cran/2019-10-16")); install.packages(c("mlogit","ggplot2"), type="source", Ncpus=4); for (p in c("mlogit","Formula","zoo","lmtest","statmod","ggplot2")) cat(p, as.character(packageVersion(p)), "\n")'
mkdir -p /run && cd /run
cp /dv/Election_Data.RData .
sed 's/^setwd("\.\.\.")/# setwd("...")/' /dv/Election_Data_Command_File.R > script.R
diff /dv/Election_Data_Command_File.R script.R || true
set +e
Rscript script.R > run.log 2>&1
echo "exit code: $?"
ls -la
Rscript /t/compare.R Table1.txt /dv/Table1.txt
