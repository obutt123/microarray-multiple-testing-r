# Multiple testing corrections: Bonferroni and Benjamini-Hochberg (FDR)

p <- c(0.001, 0.01, 0.02, 0.03, 0.06, 0.08)
m <- length(p)

alpha <- 0.05
bonf_threshold <- alpha / m
cat("Bonferroni threshold (alpha =", alpha, "):", bonf_threshold, "\n")
cat("Significant genes (Bonferroni):", which(p < bonf_threshold), "\n\n")

p_bonf <- p.adjust(p, method = "bonferroni")
cat("Bonferroni adjusted p-values:\n")
print(p_bonf)

p_bh <- p.adjust(p, method = "BH")
cat("\nBenjamini-Hochberg adjusted p-values:\n")
print(p_bh)
cat("\nSignificant genes (BH, alpha = 0.05):", which(p_bh < 0.05), "\n")

# Compare at different alpha levels
for (a in c(0.01, 0.05, 0.10)) {
  cat("\n--- alpha =", a, "---\n")
  cat("Bonferroni significant:", which(p_bonf < a), "\n")
  cat("BH significant        :", which(p_bh < a), "\n")
}