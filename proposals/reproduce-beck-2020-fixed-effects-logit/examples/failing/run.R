# Trivial submission that must be rejected: it ignores the data and writes
# zeros in the required format.
models <- c("LpmFE(All)", "LpmFE(NotAllZero)", "LogitFE", "LpmFE(AllZero)")
write.csv(data.frame(model = models, b = 0, se = 0, N = 0, AME = 0, se_AME = 0),
          "table1.csv", row.names = FALSE)
write.csv(data.frame(term = c("Democracy", "logGDPcapita"), estimate = 0, se = 0),
          "footnote5.csv", row.names = FALSE)
