# OLS Simple Regression

## Definition

Ordinary Least Squares (OLS) finds the line that minimizes the sum of squared residuals (SSR), estimating the conditional mean E(Y|X) = β₀ + β₁X.

## Formulas

**OLS estimators:**
$$\hat\beta_1 = \frac{\sum_{i=1}^n (X_i - \bar X)(Y_i - \bar Y)}{\sum_{i=1}^n (X_i - \bar X)^2} = \frac{\hat\sigma_{XY}}{\hat\sigma_X^2}$$

$$\hat\beta_0 = \bar Y - \hat\beta_1 \bar X$$

**Predicted value and residual:**
$$\hat Y_i = \hat\beta_0 + \hat\beta_1 X_i, \quad \hat u_i = Y_i - \hat Y_i$$

**Sum of squares decomposition:** → proof in [[06_ols_properties]]
$$TSS = ESS + SSR$$
- TSS = $\sum(Y_i - \bar Y)^2$ — total variation in Y
- ESS = $\sum(\hat Y_i - \bar Y)^2$ — variation explained by X
- SSR = $\sum \hat u_i^2$ — unexplained variation (residuals)

**R² (coefficient of determination):**
$$R^2 = \frac{ESS}{TSS} = 1 - \frac{SSR}{TSS}$$

**SER (Standard Error of the Regression):**
$$SER = \sqrt{\frac{SSR}{n-2}}$$

**Sample SD of Y:**
$$s_Y = \sqrt{\frac{TSS}{n-1}}$$

## SD vs SER — Key Distinction

| Measure | Formula | What it compares | Meaning |
|---|---|---|---|
| **s_Y (SD)** | √(TSS/(n−1)) | Yᵢ vs **Ȳ** (horizontal line) | Raw spread of Y before any regression |
| **SER** | √(SSR/(n−2)) | Yᵢ vs **Ŷᵢ** (fitted regression line) | Residual spread after using X to explain Y |

SER ≤ s_Y always. The better the model (higher R²), the more SER shrinks relative to s_Y.

**Relationship:**
$$SER^2 \approx s_Y^2(1-R^2)\cdot\frac{n-1}{n-2}$$

## Working Backwards from SER and R²

Given SER, R², and n, recover s_Y:
1. SSR = (n−2) × SER²
2. TSS = SSR / (1 − R²)
3. s_Y = √(TSS / (n−1))

**Exam example (class size):** SER = 8.7, R² = 0.11, n = 50:
1. SSR = 48 × 8.7² = 3633.12
2. TSS = 3633.12 / 0.89 = 4082.16
3. s_Y = √(4082.16/49) = √83.31 ≈ **9.13**

## Interpretation

**β̂₀**: predicted Y when X = 0 (often no practical meaning if X = 0 is outside the sample range)

**β̂₁**: for each 1-unit increase in X, Y is predicted to change by β̂₁ units, *on average*

**Ŷ vs E(Y|X):** Ŷ is the OLS *estimate* of the true conditional mean E(Y|X). They're not equal — E(Y|X) is the unknown population truth; Ŷ uses sample data to approximate it. For when this approximation is unbiased, see [[06_ols_properties|LSA]] and [[08_causal_inference|OVB]].

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "TSS = s_Y" | TSS = (n−1)·s_Y². TSS is total squared deviations; s_Y is the per-observation average. |
| "SSR = SER" | SSR = (n−2)·SER². Same logic. |
| "Larger n reduces bias" | Larger n reduces variance (SE), not bias. [[08_causal_inference|OVB]] stays regardless of n. |
| "Interpret β̂₀ at X=0" | Only valid if X=0 is within the sample range. Otherwise no practical meaning. |
| "R²=0 means β̂₁=0" | Yes (assuming Var(X)>0): β̂₁ = Cov(X,Y)/Var(X), and R²=0 ⟹ Cov(X,Y)=0 ⟹ β̂₁=0. |
| Rescaling X changes R² | FALSE: R² = corr(X,Y)², and correlation is invariant to linear transformations of X. → see [[02_variance_rules]] for corr proof |

## Least Squares Property of Ȳ

Ȳ minimizes Σ(Yᵢ − m)² over all possible m:

$$\sum(Y_i - m)^2 = \sum(Y_i - \bar Y)^2 + n(\bar Y - m)^2$$

The second term is ≥ 0 and equals 0 only when m = Ȳ. This is why OLS works — same principle applied to a line rather than a constant.

---
*Sources: 3b7eac27 (SER和SD的区别), 8267b291 (SD calculation error), 1a5111db and 1f778f0e (Answer verification Ch.4), 3f1da3b1 (Greeting — TSS=ESS+SSR proof)*
