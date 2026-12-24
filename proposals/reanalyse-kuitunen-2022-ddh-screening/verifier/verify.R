# Judge for reanalyse-kuitunen-2022-ddh-screening (reproducible-computation).
#
# Stages (docs/CONTRACTS.md, "Stages"):
#   prepare.R    trusted: writes input.csv (the three real scenarios and 6 generated datasets)
#   run_stage.R  untrusted: runs the submission's run.R once on input.csv, in /work
#   verify.R     this file: reads pooled.csv and contrast.csv as plain data and decides. It
#                never runs or loads anything from the submission.
#
# Every expected value is computed here from input.csv with glmm.R. The generated datasets are
# checked first: a submission that does not implement the method stops there. The published
# pooled values are compared for information only (see README.md).
env <- function(name, default) { v <- Sys.getenv(name); if (nzchar(v)) v else default }
VERIFIER <- env("US_VERIFIER", "/verifier"); PROBLEM <- env("US_PROBLEM", "/problem")
SUBMISSION <- env("US_SUBMISSION", "/submission"); PREP <- env("US_PREP", "/prep")
WORK <- env("US_WORK", "/work"); OUT <- env("US_OUT", "/out")
source(file.path(VERIFIER, "glmm.R"))
TOL <- 0.05        # log-odds scale: pooled incidence, its limits, and the odds ratio
TOL_CI <- 0.10     # log-odds scale: limits of the odds ratio (two standard errors combined)
TOL_P <- 0.01      # p value
TAU_MIN <- 0.1     # below this no interval is compared
EPS <- 1e-9
REAL <- c("published", "corrected", "strict")

json_str <- function(x) {
  x <- gsub("\\\\", "\\\\\\\\", x); x <- gsub("\"", "\\\\\"", x)
  x <- gsub("[\r\n\t]", " ", x); x <- gsub("[[:cntrl:]]", "", x)
  paste0("\"", x, "\"")
}
verdict <- function(pass, summary) {
  summary <- iconv(summary, "UTF-8", "ASCII", sub = "?")
  writeLines(sprintf("{\"schema_version\": 1, \"pass\": %s, \"score\": null, \"summary\": %s}",
                     if (pass) "true" else "false", json_str(substr(summary, 1, 950))), file.path(OUT, "verdict.json"))
  quit(save = "no", status = 0)
}
if (!file.exists(file.path(SUBMISSION, "run.R"))) verdict(FALSE, "run.R not found in the submission")
if (!file.exists(file.path(SUBMISSION, "REPORT.md"))) verdict(FALSE, "REPORT.md not found in the submission")
if (file.exists(file.path(WORK, "install_failed.txt")))
  verdict(FALSE, substr(paste(readLines(file.path(WORK, "install_failed.txt"), n = 1, warn = FALSE), collapse = " "), 1, 600))
rc <- if (file.exists(file.path(WORK, "run.rc"))) suppressWarnings(as.integer(readLines(file.path(WORK, "run.rc"), n = 1, warn = FALSE))) else NA
if (length(rc) != 1 || is.na(rc)) verdict(FALSE, "run.R did not finish")
if (rc == 124L) verdict(FALSE, "run.R exceeded its time limit")
if (rc != 0L) {
  lf <- file.path(WORK, "run.log")
  l <- if (file.exists(lf) && file.size(lf) < 5e6) paste(utils::tail(readLines(lf, warn = FALSE), 5), collapse = " | ") else ""
  verdict(FALSE, sprintf("run.R failed (exit %d): %s", rc, l))
}

read_out <- function(name, keys, values) {
  f <- file.path(WORK, "w", name)
  if (!file.exists(f)) verdict(FALSE, sprintf("run.R did not write %s", name))
  if (file.size(f) > 1e6) verdict(FALSE, sprintf("%s is larger than 1 MB", name))
  d <- tryCatch(utils::read.csv(f, colClasses = "character", check.names = FALSE), error = function(e) NULL)
  if (is.null(d) || !all(c(keys, values) %in% names(d))) verdict(FALSE, sprintf("%s must have the columns %s", name, paste(c(keys, values), collapse = ", ")))
  for (v in values) d[[v]] <- suppressWarnings(as.numeric(d[[v]]))
  d$key <- do.call(paste, c(d[keys], sep = "/"))
  if (anyDuplicated(d$key)) verdict(FALSE, sprintf("%s has more than one row for %s", name, d$key[duplicated(d$key)][1]))
  d
}
pooled <- read_out("pooled.csv", c("dataset", "outcome", "strategy"), c("per1000", "ci_low", "ci_high"))
contr <- read_out("contrast.csv", "dataset", c("odds_ratio", "ci_low", "ci_high", "p_lrt"))
input <- utils::read.csv(file.path(PREP, "input.csv"), stringsAsFactors = FALSE)

lo1000 <- function(x) suppressWarnings(qlogis(x / 1000))   # NaN outside (0, 1000) is a mismatch
near <- function(a, b, tol) length(a) == 1 && is.finite(a) && abs(a - b) <= tol + EPS
q <- qnorm(0.975)
check_dataset <- function(ds) {
  d <- input[input$dataset == ds, ]; bad <- character(0)
  for (o in unique(d$outcome)) for (s in unique(d$strategy[d$outcome == o])) {
    g <- d[d$outcome == o & d$strategy == s, ]; key <- paste(ds, o, s, sep = "/")
    f <- fit_group(g$events, g$total)
    r <- pooled[pooled$key == key, ]
    if (nrow(r) == 0) { bad <- c(bad, sprintf("pooled.csv has no row for %s", key)); next }
    if (!near(lo1000(r$per1000), f$mu, TOL)) bad <- c(bad, sprintf("%s: per1000 %.4g, expected %.4g", key, r$per1000, 1000 * plogis(f$mu)))
    if (f$tau >= TAU_MIN && !is.na(f$se)) {
      if (!near(lo1000(r$ci_low), f$mu - q * f$se, TOL)) bad <- c(bad, sprintf("%s: ci_low %.4g, expected %.4g", key, r$ci_low, 1000 * plogis(f$mu - q * f$se)))
      if (!near(lo1000(r$ci_high), f$mu + q * f$se, TOL)) bad <- c(bad, sprintf("%s: ci_high %.4g, expected %.4g", key, r$ci_high, 1000 * plogis(f$mu + q * f$se)))
    }
  }
  side <- function(s) { g <- d[d$outcome == "late" & d$strategy == s, ]; list(y = g$events, n = g$total) }
  e <- contrast(side("selective"), side("universal")); r <- contr[contr$dataset == ds, ]
  if (nrow(r) == 0) bad <- c(bad, sprintf("contrast.csv has no row for %s", ds))
  else {
    lg <- function(x) suppressWarnings(log(x))
    if (!near(lg(r$odds_ratio), e$lor, TOL)) bad <- c(bad, sprintf("%s: odds_ratio %.4g, expected %.4g", ds, r$odds_ratio, exp(e$lor)))
    if (!is.na(e$se)) {
      if (!near(lg(r$ci_low), e$lor - q * e$se, TOL_CI)) bad <- c(bad, sprintf("%s: odds ratio ci_low %.4g, expected %.4g", ds, r$ci_low, exp(e$lor - q * e$se)))
      if (!near(lg(r$ci_high), e$lor + q * e$se, TOL_CI)) bad <- c(bad, sprintf("%s: odds ratio ci_high %.4g, expected %.4g", ds, r$ci_high, exp(e$lor + q * e$se)))
    }
    if (!near(r$p_lrt, e$p, TOL_P)) bad <- c(bad, sprintf("%s: p_lrt %.4g, expected %.4g", ds, r$p_lrt, e$p))
  }
  list(bad = bad, contrast = e)
}
stop_if <- function(bad, what) if (length(bad) > 0)
  verdict(FALSE, sprintf("%s: %d values are missing or beyond tolerance; first: %s", what, length(bad), paste(utils::head(bad, 3), collapse = "; ")))

stop_if(unlist(lapply(setdiff(unique(input$dataset), REAL), function(g) check_dataset(g)$bad)), "generated datasets")
real <- lapply(REAL, check_dataset); names(real) <- REAL
stop_if(unlist(lapply(real, `[[`, "bad")), "real data")

# The report must state the three real comparisons, in table rows
# | dataset | odds_ratio | ci_low | ci_high | p_lrt |   (values as computed, 3 digits or more)
rf <- file.path(SUBMISSION, "REPORT.md")
if (file.size(rf) > 1e6) verdict(FALSE, "REPORT.md is larger than 1 MB")
rl <- iconv(readLines(rf, warn = FALSE), "UTF-8", "ASCII", sub = "?")
ROUND <- 0.01
for (ds in REAL) {
  cells <- lapply(strsplit(sub("^\\s*\\|", "", grep(sprintf("^\\s*\\|\\s*%s\\s*\\|", ds), rl, value = TRUE)), "|", fixed = TRUE), trimws)
  if (length(cells) != 1) verdict(FALSE, sprintf("REPORT.md must have exactly one table row for %s; found %d", ds, length(cells)))
  v <- suppressWarnings(as.numeric(cells[[1]][2:5])); e <- real[[ds]]$contrast
  lg <- function(x) suppressWarnings(log(x))
  ok <- near(lg(v[1]), e$lor, TOL + ROUND) && near(v[4], e$p, TOL_P + ROUND) &&
    (is.na(e$se) || (near(lg(v[2]), e$lor - q * e$se, TOL_CI + ROUND) && near(lg(v[3]), e$lor + q * e$se, TOL_CI + ROUND)))
  if (!ok) verdict(FALSE, sprintf("the REPORT.md row for %s does not match the values computed from the data", ds))
}

# For information: how many of the 12 published estimates the submission reproduces as printed.
pub <- utils::read.csv(file.path(PROBLEM, "inputs", "published_pooled.csv"), stringsAsFactors = FALSE)
m <- merge(pub, pooled[pooled$dataset == "published", ], by = c("outcome", "strategy"), suffixes = c(".pub", ".got"))
same <- abs(m$per1000.got - m$per1000.pub) <= 0.05 + 1e-6
line <- vapply(REAL, function(s) { r <- contr[contr$dataset == s, ]; sprintf("%s OR %.2f (%.2f-%.2f), p %.2g", s, r$odds_ratio, r$ci_low, r$ci_high, r$p_lrt) }, "")
verdict(TRUE, sprintf("All values match. Late detection, universal vs selective: %s. Published point estimates reproduced as printed: %d of 12.",
                      paste(line, collapse = "; "), sum(same)))
