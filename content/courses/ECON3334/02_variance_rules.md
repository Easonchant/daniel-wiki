# Variance Algebra Rules

## Definition

Rules governing how variance and covariance transform under linear operations on random variables.

## Intuition

Variance measures squared spread. When you scale a variable by c, deviations from the mean also scale by c — and since variance uses **squared** deviations, the c gets squared too. Constants add nothing to spread but do affect means.

## Formulas

**Scaling rule:**
$$\text{Var}(cX) = c^2 \text{Var}(X)$$
(NOT c·Var(X) — the constant gets **squared**)

**Adding a constant:**
$$\text{Var}(a + X) = \text{Var}(X)$$
(Adding a constant shifts the distribution but doesn't change spread)

**Sum of two variables (general):**
$$\text{Var}(Y_1 + Y_2) = \text{Var}(Y_1) + \text{Var}(Y_2) + 2\,\text{Cov}(Y_1, Y_2)$$

**Linear combination:**
$$\text{Var}(aX + bY) = a^2\sigma_X^2 + 2ab\,\sigma_{XY} + b^2\sigma_Y^2$$

**Covariance linearity:**
$$\text{Cov}(a + bX + cV,\; Y) = b\,\sigma_{XY} + c\,\sigma_{VY}$$
(Constants disappear from covariance)

**Variance of the sample mean (iid case):** → connects to [[01_statistical_inference|SE = σ/√n]]
$$\text{Var}(\bar{Y}) = \frac{\sigma_Y^2}{n}$$

**General case (correlated observations with common ρ):**
$$\text{Var}(\bar{Y}) = \frac{\sigma_Y^2}{n} + \frac{(n-1)}{n}\rho\sigma_Y^2$$

The iid formula is the special case where ρ = 0.

**Why n(n−1) cross terms exist in Var(ΣYᵢ):**
- n variables → n(n−1)/2 unique pairs
- Each pair contributes 2·Cov (from the 2ab cross term in (a+b)²)
- Total: 2 × n(n−1)/2 = **n(n−1)** cross terms

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| Var(cX) = c·Var(X) | Must square the constant: Var(cX) = **c²**·Var(X) |
| Drop Cov term without checking independence | Cov term only vanishes when variables are independent. If ρ ≠ 0, it stays. |
| Var(Y₁+Y₂) = Var(Y₁)+Var(Y₂) | Only valid when Cov(Y₁,Y₂) = 0 (independence) |
| Count cross terms as n instead of n(n−1) | For n variables, there are n(n−1) ordered cross terms total |
| Corr ∈ (−1,1) just assumed | Can be proved: Var(aX+Y) ≥ 0 always → choosing a = −σ_XY/σ_X² gives σ²_XY ≤ σ²_X·σ²_Y → \|corr\| ≤ 1 (also used in [[05_ols_simple_regression|R² = corr²]]) |

## Example

**Problem 2.26 style (n=2, correlated):**

Var(Ȳ) = Var((Y₁+Y₂)/2) = (1/4)·Var(Y₁+Y₂)
= (1/4)[Var(Y₁) + Var(Y₂) + 2·Cov(Y₁,Y₂)]
= (1/4)[σ²_Y + σ²_Y + 2ρσ²_Y]
= σ²_Y/2 + ρσ²_Y/2

Key step: the (1/2)² = **1/4**, NOT 1/2.

---
*Sources: 3f1da3b1 (Greeting — Problem 2.26 walkthrough)*
