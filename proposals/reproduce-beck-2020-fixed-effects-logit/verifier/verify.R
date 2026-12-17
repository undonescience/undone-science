# Judge for reproduce-beck-2020-fixed-effects-logit (reproducible-computation).
#
# Stages (docs/CONTRACTS.md, "Stages"):
#   prepare.R    trusted: builds the perturbed data (five countries removed)
#   run_stage.R  untrusted: installs the vendored packages and runs run.R twice, in /work
#   verify.R     this file: reads what /work holds, as plain data, and decides. It never
#                runs or loads anything from the submission.
#
# It compares table1.csv and footnote5.csv of the first run with the deposited results at their
# published precision, then checks that the second run, on perturbed data, follows the data.
# It deliberately does not compute the clustered standard errors or the marginal effect, which
# are the substance of the task.

env <- function(name, default) { v <- Sys.getenv(name); if (nzchar(v)) v else default }
PROBLEM <- env("US_PROBLEM", "/problem")
SUBMISSION <- env("US_SUBMISSION", "/submission")
DATA <- env("US_DATA", "/data")
WORK <- env("US_WORK", "/work")
OUT <- env("US_OUT", "/out")
TABLE_TOL <- 0.0005 + 1e-9
FOOT_TOL <- 0.0001 + 1e-9
MODELS <- c("LpmFE(All)", "LpmFE(NotAllZero)", "LogitFE", "LpmFE(AllZero)")
TERMS <- c("Democracy", "logGDPcapita")

json_str <- function(x) {
  x <- gsub("\\\\", "\\\\\\\\", x)
  x <- gsub("\"", "\\\\\"", x)
  x <- gsub("[\r\n\t]", " ", x)
  x <- gsub("[[:cntrl:]]", "", x)
  paste0("\"", x, "\"")
}
verdict <- function(pass, summary) {
  writeLines(sprintf("{\"schema_version\": 1, \"pass\": %s, \"score\": null, \"summary\": %s}",
                     if (pass) "true" else "false", json_str(substr(summary, 1, 900))),
             file.path(OUT, "verdict.json"))
  quit(save = "no", status = 0)
}
tail_of <- function(path, n = 8) {
  if (!file.exists(path)) return("")
  paste(utils::tail(readLines(path, warn = FALSE), n), collapse = " | ")
}

# ------------------------------------------------------------------ reference
# A problem here is a verifier fault, never a rejection.
read_reference <- function() {
  lines <- readLines(file.path(PROBLEM, "reference", "beck_table_1.txt"), warn = FALSE)
  rows <- grep("^(LpmFE|LogitFE)", lines, value = TRUE)
  tab <- matrix(NA_real_, 4, 5, dimnames = list(MODELS, c("b", "se", "N", "AME", "se_AME")))
  for (r in rows) {
    parts <- strsplit(sub("\\s+$", "", r), "\\s{2,}")[[1]]
    name <- gsub(" ", "", parts[1])
    values <- as.numeric(unlist(strsplit(trimws(paste(parts[-1], collapse = " ")), "\\s+")))
    tab[name, seq_along(values)] <- values
  }
  fn <- readLines(file.path(PROBLEM, "reference", "fn_5.txt"), warn = FALSE)
  start <- grep("Uncorrected structural parameter", fn, fixed = TRUE)[1]
  foot <- matrix(NA_real_, 2, 2, dimnames = list(TERMS, c("estimate", "se")))
  for (t in TERMS) {
    line <- grep(paste0("^", t, "\\s"), fn[start:length(fn)], value = TRUE)[1]
    foot[t, ] <- as.numeric(strsplit(trimws(line), "\\s+")[[1]][2:3])
  }
  stopifnot(!anyNA(tab[, 1:3]), !anyNA(tab["LogitFE", 4:5]), !anyNA(foot))
  list(table = tab, foot = foot)
}
ref <- read_reference()

# ---------------------------------------------------------------------- the runs
if (!file.exists(file.path(SUBMISSION, "run.R"))) verdict(FALSE, "run.R not found in the submission")
if (file.exists(file.path(WORK, "install_failed.txt")))
  verdict(FALSE, substr(paste(readLines(file.path(WORK, "install_failed.txt"), n = 1, warn = FALSE), collapse = " "), 1, 600))

read_run <- function(name, label) {
  rc_file <- file.path(WORK, paste0(name, ".rc"))
  rc <- suppressWarnings(as.integer(if (file.exists(rc_file)) readLines(rc_file, n = 1, warn = FALSE) else NA))
  if (is.na(rc)) verdict(FALSE, sprintf("run.R did not finish %s", label))
  if (rc == 124L) verdict(FALSE, sprintf("run.R exceeded its time limit %s", label))
  if (rc != 0L) verdict(FALSE, sprintf("run.R failed %s(exit %s): %s", label, rc, tail_of(file.path(WORK, paste0(name, ".log")))))
  dir <- file.path(WORK, name)

  read_result <- function(file, key, rows, cols) {
    path <- file.path(dir, file)
    if (!file.exists(path)) verdict(FALSE, sprintf("run.R did not write %s %s", file, label))
    d <- tryCatch(utils::read.csv(path, check.names = FALSE, strip.white = TRUE), error = function(e) NULL)
    if (is.null(d) || !all(c(key, cols) %in% names(d))) verdict(FALSE, sprintf("%s %sneeds the columns %s", file, label, paste(c(key, cols), collapse = ",")))
    i <- match(rows, gsub(" ", "", d[[key]]))
    if (anyNA(i) || nrow(d) != length(rows)) verdict(FALSE, sprintf("%s %smust have exactly the rows %s", file, label, paste(rows, collapse = ", ")))
    m <- sapply(cols, function(cl) suppressWarnings(as.numeric(d[[cl]][i])))
    dimnames(m) <- list(rows, cols)
    m
  }
  list(table = read_result("table1.csv", "model", MODELS, c("b", "se", "N", "AME", "se_AME")),
       foot = read_result("footnote5.csv", "term", TERMS, c("estimate", "se")))
}

first_difference <- function(got, want, tol, file) {
  for (r in rownames(want)) for (cl in colnames(want)) {
    if (is.na(want[r, cl])) next
    limit <- if (cl == "N") 0 else tol
    if (!is.finite(got[r, cl]) || abs(got[r, cl] - want[r, cl]) > limit)
      return(sprintf("%s, %s of %s: %s differs from the deposited %s", file, cl, r, format(got[r, cl], digits = 8), format(want[r, cl])))
  }
  NULL
}

first <- read_run("w1", "")
diffs <- c(first_difference(first$table, ref$table, TABLE_TOL, "table1.csv"),
           first_difference(first$foot, ref$foot, FOOT_TOL, "footnote5.csv"))
if (length(diffs)) verdict(FALSE, paste(diffs, collapse = "; "))

# ------------------------------------------------------- perturbed-data check
# The prepare stage removed the five highest-numbered countries in which `graduate` varies.
d <- foreign::read.dta(file.path(DATA, "besley.dta"))
varies <- tapply(d$graduate, d$country, function(x) length(unique(x)) > 1)
drop <- utils::tail(sort(as.numeric(names(varies)[varies])), 5)
d2 <- d[!d$country %in% drop, ]
second <- read_run("w2", "on perturbed data ")

in_varying <- d2$country %in% as.numeric(names(varies)[varies])
samples <- list(d2, d2[in_varying, ], d2[in_varying, ], d2[!in_varying, ])
n <- vapply(samples, nrow, 1L)
if (!isTRUE(all(second$table[, "N"] == n)))
  verdict(FALSE, sprintf("on perturbed data N should be %s, table1.csv reports %s", paste(n, collapse = "/"), paste(second$table[, "N"], collapse = "/")))

within_slope <- function(s) {
  dm <- function(v) v - stats::ave(v, s$country)
  unname(stats::coef(stats::lm.fit(cbind(dm(s$Democracy), dm(s$logGDPcapita)), dm(s$graduate)))[1])
}
for (i in 1:2) {
  want <- within_slope(samples[[i]])
  if (!isTRUE(abs(second$table[i, "b"] - want) <= 0.001))
    verdict(FALSE, sprintf("on perturbed data, b of %s does not follow the data", MODELS[i]))
}
moved <- function(a, b) any(abs(a - b) > 1e-9, na.rm = TRUE)
for (cl in c("b", "se", "AME", "se_AME"))
  if (!moved(second$table["LogitFE", cl], first$table["LogitFE", cl]))
    verdict(FALSE, sprintf("on perturbed data, %s of LogitFE did not change: it does not appear to be computed from the data", cl))
if (!moved(second$foot, first$foot))
  verdict(FALSE, "on perturbed data, footnote5.csv did not change: it does not appear to be computed from the data")

verdict(TRUE, "Table 1 and the footnote 5 estimates match the deposited results at their published precision; results follow perturbed data")
