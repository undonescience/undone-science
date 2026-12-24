# Prepare stage (trusted, no submitted code): builds the perturbed data for the second run.
# The five highest-numbered countries in which `graduate` varies are removed.
env <- function(name, default) { v <- Sys.getenv(name); if (nzchar(v)) v else default }
DATA <- env("US_DATA", "/data")
PREP <- env("US_PREP", "/prep")

d <- foreign::read.dta(file.path(DATA, "besley.dta"))
varies <- tapply(d$graduate, d$country, function(x) length(unique(x)) > 1)
drop <- utils::tail(sort(as.numeric(names(varies)[varies])), 5)
dir.create(file.path(PREP, "perturbed"))
foreign::write.dta(d[!d$country %in% drop, ], file.path(PREP, "perturbed", "besley.dta"), version = 10L)
