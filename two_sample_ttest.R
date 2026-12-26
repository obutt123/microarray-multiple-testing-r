# Two-sample t-tests: two-sided, left-sided, and right-sided

X1 <- c(-0.008178497, 0.004405896, -0.010696539, -0.027684961, 0.087134834)
X2 <- c(0.5873832, 0.4127324, 0.5617457, 0.3830783, 0.5128472)

cat("=== Two-sided (H1: mu1 != mu2) ===\n")
print(t.test(X1, X2, alternative = "two.sided"))

cat("\n=== Left-sided (H1: mu1 < mu2) ===\n")
print(t.test(X1, X2, alternative = "less"))

cat("\n=== Right-sided (H1: mu1 > mu2) ===\n")
print(t.test(X1, X2, alternative = "greater"))