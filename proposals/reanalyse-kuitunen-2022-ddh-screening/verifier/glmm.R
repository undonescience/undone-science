# Trusted reference implementation, base R only.
# Model for the studies of one strategy: events_i ~ Binomial(total_i, plogis(mu + u_i)),
# u_i ~ Normal(0, tau^2). Maximum likelihood; each study's integral is computed by adaptive
# Gauss-Hermite quadrature with M nodes.
M <- 40L
GH <- local({
  i <- seq_len(M - 1); J <- matrix(0, M, M)
  J[cbind(i, i + 1)] <- J[cbind(i + 1, i)] <- sqrt(i / 2)
  e <- eigen(J, symmetric = TRUE)
  list(x = e$values, lw = log(sqrt(pi) * e$vectors[1, ]^2))
})
log1pexp <- function(x) ifelse(x > 30, x, log1p(exp(pmin(x, 30))))
logsumexp <- function(m) { a <- apply(m, 1, max); a + log(rowSums(exp(m - a))) }

# Log-likelihood without the binomial coefficients (they cancel in every use made here).
loglik <- function(mu, tau, y, n) {
  if (tau <= 0) return(sum(y * mu - n * log1pexp(mu)))
  z <- numeric(length(y))
  for (it in 1:200) {                       # mode of each integrand (strictly concave)
    p <- plogis(mu + tau * z)
    step <- (tau * (y - n * p) - z) / (tau^2 * n * p * (1 - p) + 1)
    z <- z + pmax(pmin(step, 1), -1)
    if (max(abs(step)) < 1e-10) break
  }
  p <- plogis(mu + tau * z)
  s <- 1 / sqrt(tau^2 * n * p * (1 - p) + 1)
  zz <- z + outer(s * sqrt(2), GH$x)
  eta <- mu + tau * zz
  h <- y * eta - n * log1pexp(eta) - zz^2 / 2
  sum(log(s * sqrt(2)) - 0.5 * log(2 * pi) + logsumexp(sweep(h, 2, GH$x^2 + GH$lw, "+")))
}

# groups: list of list(y, n). One common mu, one tau per group. Best of several starts.
fit <- function(groups) {
  nll <- function(p) {
    v <- -sum(mapply(function(g, lt) loglik(p[1], exp(lt), g$y, g$n), groups, p[-1]))
    if (is.finite(v)) v else 1e10
  }
  y <- unlist(lapply(groups, `[[`, "y")); n <- unlist(lapply(groups, `[[`, "n"))
  mu0 <- c(qlogis((sum(y) + 0.5) / (sum(n) + 1)), mean(qlogis((y + 0.5) / (n + 1))))
  best <- NULL
  for (m in mu0) for (t0 in log(c(0.3, 1, 2.5))) {
    o <- optim(c(m, rep(t0, length(groups))), nll, control = list(maxit = 4000, reltol = 1e-13))
    o <- optim(o$par, nll, method = "BFGS", control = list(maxit = 500, reltol = 1e-14))
    if (is.null(best) || o$value < best$value) best <- o
  }
  list(mu = best$par[1], tau = exp(best$par[-1]), ll = -best$value, nll = nll, par = best$par)
}

# One strategy: estimate and the standard error of mu from the observed information of
# (mu, log tau). When tau is at the edge (< 0.1) the interval is not defined well enough to
# be compared: se is NA and the judge checks the estimate only.
fit_group <- function(y, n) {
  f <- fit(list(list(y = y, n = n)))
  se <- NA_real_
  if (f$tau >= 0.1) {
    H <- optimHess(f$par, f$nll, control = list(ndeps = c(1e-3, 1e-3)))
    v <- tryCatch(solve(H)[1, 1], error = function(e) NA_real_)
    if (is.finite(v) && v > 0) se <- sqrt(v)
  }
  list(mu = f$mu, tau = f$tau, ll = f$ll, se = se)
}

# universal versus selective: odds ratio with Wald interval, and likelihood-ratio test of a
# common mu (each strategy keeps its own tau), chi-square with 1 degree of freedom.
contrast <- function(sel, uni) {
  a <- fit_group(sel$y, sel$n); b <- fit_group(uni$y, uni$n)
  z <- fit(list(sel, uni))
  se <- sqrt(a$se^2 + b$se^2)
  list(lor = b$mu - a$mu, se = se,
       p = pchisq(max(0, 2 * (a$ll + b$ll - z$ll)), 1, lower.tail = FALSE))
}
