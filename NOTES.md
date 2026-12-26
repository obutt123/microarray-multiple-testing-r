# Conceptual Notes

## Microarrays & Gene Expression
- **Microarrays** measure expression levels of thousands of genes simultaneously by detecting mRNA bound to probes on a chip.
- A gene is **expressed** when it is actively transcribed into mRNA (and translated into protein). Higher signal indicates more mRNA copies.

## Perfect Match (PM) vs Mismatch (MM) Probes
- **PM probe**: 25-mer oligonucleotide perfectly complementary to the target sequence — measures specific binding.
- **MM probe**: Same sequence except the 13th base is mismatched — measures non-specific binding/background.
- **PM − MM** estimates true specific hybridization signal.

## Multiple Testing Corrections
Given \(p = (0.001, 0.01, 0.02, 0.03, 0.06, 0.08)\), \(m = 6\):
- **Bonferroni**: threshold \(\alpha/m = 0.05/6 \approx 0.0083\). At \(\alpha=0.05\), only gene 1 (\(p=0.001\)) is significant. Controls FWER; conservative.
- **Benjamini-Hochberg (FDR)**: less conservative. At \(\alpha=0.05\), genes 1–4 are significant. Controls false discovery rate.

## Directional vs Two-Sided t-Tests
- **Two-sided**: tests any difference (\(\mu_1 \neq \mu_2\)).
- **Left-sided**: tests \(\mu_1 < \mu_2\) (smallest p-value when sample 1 is lower).
- **Right-sided**: tests \(\mu_1 > \mu_2\) (p-value near 1 when sample 1 is lower).
- Same t-statistic; only tail area differs.

## Logistic Regression
- Used for binary outcomes (0/1).
- Models log-odds: \(\log\!\left(\frac{p}{1-p}\right) = \beta_0 + \beta_1 X_1 + \dots\)
- Uses logit link; coefficients map to odds ratios.