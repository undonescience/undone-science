# Prepare stage (trusted, no submitted code). Writes /prep/input.csv: the three real scenarios
# plus N_GEN generated datasets. The generated events are simulated with a fresh random seed
# at every verification, so their answers cannot be written into a submission beforehand.
env <- function(name, default) { v <- Sys.getenv(name); if (nzchar(v)) v else default }
source(file.path(env("US_VERIFIER", "/verifier"), "build_inputs.R"))
N_GEN <- 6
prep <- env("US_PREP", "/prep")
real <- build_scenarios(env("US_PROBLEM", "/problem"))

seed_hex <- system("od -An -N4 -tu4 /dev/urandom", intern = TRUE)
set.seed(as.integer(as.numeric(trimws(seed_hex)) %% 2147483647))
gen <- function(g) {
  one <- function(strategy, mu) {
    k <- sample(14:24, 1); tau <- runif(1, 0.6, 1.4)
    total <- round(exp(runif(k, log(2000), log(150000))))
    events <- rbinom(k, total, plogis(mu + rnorm(k, 0, tau)))
    data.frame(dataset = sprintf("g%d", g), outcome = "late", strategy = strategy,
               ref = seq_len(k), events = events, total = total)
  }
  mu <- qlogis(runif(1, 0.4, 2) / 1000)
  rbind(one("selective", mu), one("universal", mu + runif(1, -1.2, 0.6)))
}
all <- rbind(real, do.call(rbind, lapply(seq_len(N_GEN), gen)))
utils::write.csv(all, file.path(prep, "input.csv"), row.names = FALSE, quote = FALSE)
