# Microarray Analysis: Multiple Testing & Hypothesis Testing in R

Statistical analysis scripts for microarray gene expression data: multiple testing correction (Bonferroni, Benjamini-Hochberg) and two-sample t-tests.

## Contents

- `multiple_testing.R` — Bonferroni (FWER) and Benjamini-Hochberg (FDR) corrections on a set of p-values across different \(\alpha\) levels
- `two_sample_ttest.R` — Two-sided, left-sided, and right-sided two-sample t-tests
- `NOTES.md` — Background on microarrays, PM/MM probe pairs, and logistic regression

## Run

```bash
Rscript multiple_testing.R
Rscript two_sample_ttest.R
