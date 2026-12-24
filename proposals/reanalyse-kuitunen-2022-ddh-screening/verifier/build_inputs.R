# Shared by prepare.R and verify.R (both trusted). Applies inputs/corrections.csv to the
# late-detection rows of inputs/studies.csv and returns the three scenarios in one table.
# "strict" applies the rows of "corrected" and its own.
build_scenarios <- function(problem) {
  rd <- function(f) utils::read.csv(file.path(problem, "inputs", f), encoding = "UTF-8", stringsAsFactors = FALSE)
  s <- rd("studies.csv"); fix <- rd("corrections.csv")
  apply_fix <- function(d, f) {
    for (i in seq_len(nrow(f))) {
      j <- which(d$outcome == "late" & d$ref == f$ref[i])
      stopifnot(length(j) == 1)
      if (f$action[i] == "drop") d <- d[-j, ]
      else if (f$action[i] == "strategy") d$strategy[j] <- f$value[i]
      else if (f$action[i] == "events") d$events[j] <- as.integer(f$value[i])
      else stop("unknown action")
    }
    d
  }
  corrected <- apply_fix(s, fix[fix$scenario == "corrected", ])
  strict <- apply_fix(corrected, fix[fix$scenario == "strict", ])
  late <- function(d) d[d$outcome == "late", ]
  one <- function(name, d) data.frame(dataset = name, d[, c("outcome", "strategy", "ref", "events", "total")])
  rbind(one("published", s), one("corrected", late(corrected)), one("strict", late(strict)))
}
