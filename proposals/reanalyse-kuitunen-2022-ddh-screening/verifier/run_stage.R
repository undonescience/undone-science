# Run stage (untrusted). Installs vendored packages offline, then runs the submission's run.R
# once, in /work/w, with the input.csv of the prepare stage. It cannot write a verdict: the
# judge (verify.R) reads /work as plain data.
env <- function(name, default) { v <- Sys.getenv(name); if (nzchar(v)) v else default }
SUBMISSION <- env("US_SUBMISSION", "/submission")
PREP <- env("US_PREP", "/prep")
WORK <- env("US_WORK", "/work")
RUN_TIMEOUT <- 60 * 60

lib <- file.path(tempdir(), "rlib"); dir.create(lib)
vendor <- file.path(SUBMISSION, "vendor")
if (dir.exists(vendor)) {
  order_file <- file.path(vendor, "ORDER")
  pkgs <- if (file.exists(order_file)) trimws(readLines(order_file, warn = FALSE)) else list.files(vendor, pattern = "[.]tar[.]gz$")
  for (p in pkgs[nzchar(pkgs)]) {
    log <- file.path(tempdir(), "install.log")
    rc <- system2(file.path(R.home("bin"), "R"), c("CMD", "INSTALL", "--no-docs", "--no-html", paste0("--library=", lib),
                  shQuote(file.path(vendor, p))), stdout = log, stderr = log, env = paste0("R_LIBS=", lib))
    if (rc != 0) {
      writeLines(sprintf("vendored package %s failed to install offline: %s", p,
                         paste(utils::tail(readLines(log, warn = FALSE), 5), collapse = " | ")), file.path(WORK, "install_failed.txt"))
      quit(save = "no", status = 0)
    }
  }
}
if (file.exists(file.path(SUBMISSION, "run.R"))) {
  dir <- file.path(WORK, "w"); dir.create(dir)
  file.copy(setdiff(list.files(SUBMISSION, full.names = TRUE), vendor), dir, recursive = TRUE)
  unlink(file.path(dir, c("pooled.csv", "contrast.csv", "input.csv")))  # never accept pre-written results
  file.copy(file.path(PREP, "input.csv"), dir)
  log <- file.path(WORK, "run.log")
  owd <- setwd(dir)
  rc <- system2(file.path(R.home("bin"), "Rscript"), "run.R", stdout = log, stderr = log,
                env = paste0("R_LIBS=", lib), timeout = RUN_TIMEOUT)
  setwd(owd)
  writeLines(as.character(rc), file.path(WORK, "run.rc"))
}
