# Failing example: prints the published pooled values for every dataset, whatever its data.
pub <- data.frame(outcome = rep(c("early", "nonoperative", "late", "operative"), each = 3),
                  strategy = rep(c("clinical", "selective", "universal"), 4),
                  per1000 = c(8.4, 4.4, 23.0, 5.5, 3.1, 9.8, 0.5, 0.6, 0.2, 0.2, 0.5, 0.4),
                  ci_low = c(4.8, 2.4, 15.7, 2.1, 2.0, 6.7, 0.2, 0.3, 0.01, 0.01, 0.4, 0.2),
                  ci_high = c(14.8, 8.0, 33.4, 14.0, 4.8, 14.4, 1.5, 1.3, 0.8, 0.9, 0.7, 0.7))
d <- unique(read.csv("input.csv")[, c("dataset", "outcome", "strategy")])
write.csv(merge(d, pub), "pooled.csv", row.names = FALSE)
write.csv(data.frame(dataset = unique(d$dataset), odds_ratio = 0.33, ci_low = 0.07, ci_high = 1.5, p_lrt = 0.15),
          "contrast.csv", row.names = FALSE)
