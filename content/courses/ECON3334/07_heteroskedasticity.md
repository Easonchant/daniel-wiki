# Heteroskedasticity and Robust Standard Errors

## Definition

**Heteroskedasticity**: the variance of the error term u is not constant — it changes with X:
$$\text{Var}(u_i | X_i) \neq \text{constant}$$

**Homoskedasticity**: $\text{Var}(u_i | X_i) = \sigma^2$ (constant for all X).

## Intuition

Think of wage vs education. People with low education all end up in similar jobs → wages cluster tightly (small spread). People with high education end up in banking, NGOs, startups → wages span a huge range. The scatter plot looks like a trumpet: narrow on the left, wide on the right. That's heteroskedasticity.

## What Heteroskedasticity Does and Doesn't Do

| Effect | Heteroskedasticity |
|---|---|
| β̂ unbiasedness | ✅ NOT affected — β̂ is still unbiased (requires only [[06_ols_properties\|LSA1]]: E(u\|X)=0) |
| SE calculation | ❌ Affected — homo-only SE formula is incorrect |
| t-stat, p-value, CI | ❌ Wrong if you use homo-only SE → see [[04_hypothesis_testing]] |
| OLS efficiency (Gauss-Markov BLUE) | ❌ OLS is no longer BLUE → see [[06_ols_properties]] |

Key insight: **heteroskedasticity doesn't break OLS, it breaks the standard error formula.**

## Two SE Formulas

### Homoskedasticity-Only SE
Assumes $\text{Var}(u|X) = \sigma^2$ (constant). Simplifies the SE formula but **wrong** when errors are heteroskedastic.

### Heteroskedasticity-Robust SE (White SE)
Does NOT assume constant variance. Directly estimates $\text{Var}((X_i - \mu_X)u_i)$ from the sample using $(X_i - \bar X)^2 \hat u_i^2$.

**Formula for sd(β̂₁):**
$$\text{sd}(\hat\beta_1) = \frac{1}{\sqrt{n}} \cdot \frac{\sqrt{\text{Var}((X_i-\mu_X)u_i)}}{\text{Var}(X_i)}$$

Robust SE uses sample data to estimate the numerator directly, without assuming it factorizes as $\sigma^2 \cdot \text{Var}(X)$.

## Practical Guideline

**Always use robust SE in modern empirical work.** Reason:

| Actual errors | Homo-only SE | Robust SE |
|---|---|---|
| Homoskedastic | ✅ Correct | ✅ Correct (approx) |
| Heteroskedastic | ❌ Wrong | ✅ Correct |

Using robust SE is a "never lose" strategy — it's valid in both cases. The only downside is slightly less efficiency when errors are truly homoskedastic, which is rarely a practical concern.

## Which SE is Larger?

**No fixed rule.** The relative size depends on $\text{Cov}((X-\mu_X)^2, u^2)$:
- If positive: robust SE > homo SE
- If negative: robust SE < homo SE

Don't assume robust SE is always larger.

## Testing for Heteroskedasticity

### White Test
Regress $\hat u_i^2$ on $X_i, X_i^2, X_i X_j$ etc.

LM statistic = n × R² ~ [[03_distributions|χ²(q)]] under H₀ (homoskedasticity)

where q = number of regressors in the auxiliary regression.

### Breusch-Pagan Test
Regress $\hat u_i^2$ on $X_1, X_2, ..., X_k$ only (no squared or cross terms).

Same formula: LM = n × R² ~ χ²(k).

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "Heteroskedasticity means E(u\|X) ≠ 0" | NO. Heteroskedasticity means Var(u\|X) ≠ constant. E(u\|X)=0 can still hold (LSA1 intact). The two are independent. |
| "Heteroskedasticity biases β̂" | NO. It only affects SE. β̂ stays unbiased. |
| "Robust SE is always larger than homo SE" | Not necessarily — depends on the data. |
| "Degrees of freedom for White test" | Count all terms in the auxiliary regression (including cross terms like X₁X₂). |

## Example: White Test

n = 200, model: Y = β₀ + β₁X₁ + β₂X₂ + u

Auxiliary regression of û² on X₁, X₂ gives R² = 0.045.

LM = 200 × 0.045 = **9.0** ~ χ²(2) under H₀.

5% critical value for χ²(2) = 5.99. Since 9.0 > 5.99, **reject H₀** → heteroskedasticity detected → use robust SE.

---
*Sources: d11e2c4a (Understanding slide concepts — hetero/robust SE), 7898b824 (exam prep — Breusch-Pagan)*
