# Key Distributions in Econometrics

## Definition

Four distributions assumed known as prerequisite in ECON3334; two derived distributions used in hypothesis testing.

## Summary Table (Must Memorize)

| Distribution | E(X) | Var(X) | Support | Shape |
|---|---|---|---|---|
| **Bernoulli(p)** | p | p(1−p) | {0, 1} | — |
| **Normal(μ, σ²)** | μ | σ² | (−∞, ∞) | Symmetric bell |
| **Uniform(a, b)** | (a+b)/2 | (b−a)²/12 | [a, b] | Flat |
| **Chi-square χ²(k)** | k | 2k | [0, ∞) | Right-skewed |
| **t(m)** | 0 | m/(m−2) | (−∞, ∞) | Symmetric, heavier tails |
| **F(q, m)** | ≈1 | — | [0, ∞) | Right-skewed |

## Chi-Square Distribution

**Definition**: Sum of k independent squared standard normals.

$$W = Z_1^2 + Z_2^2 + \cdots + Z_k^2 \sim \chi^2(k)$$

**Intuition**: Every time you square a standard normal and add the results, you're building a χ². The "k" (degrees of freedom) is just how many Z² terms you added. W can never be negative (it's a sum of squares).

**Why 2k variance**: Each Z² has Var = E(Z⁴) − [E(Z²)]² = 3 − 1 = 2. With k independent terms: Var(W) = k·2 = 2k.

**Where it appears in econometrics:**
- F-test internals (numerator and denominator are each χ²/df) → see [[09_multiple_regression]]
- Breusch-Pagan / White test for [[07_heteroskedasticity]]: LM = n·R² ~ χ²(q) under H₀
- Hausman test (panel data)

## t Distribution

$$t = \frac{Z}{\sqrt{\chi^2(k)/k}}, \quad Z \sim N(0,1) \text{ independent of } \chi^2(k)$$

Used for [[04_hypothesis_testing|hypothesis tests]] on regression coefficients: $t = \hat\beta_j / SE(\hat\beta_j)$ → see [[05_ols_simple_regression]]

## F Distribution

$$F = \frac{\chi^2(q)/q}{\chi^2(m)/m}$$

**Two degrees of freedom — order matters:** q = numerator df (number of restrictions), m = denominator df = n−k−1.

**Key link**: When q = 1, F = t² (one-restriction F-test equals squared t-test).

## Uniform Variance Derivation

$$\text{Var}(X) = E(X^2) - [E(X)]^2 = \frac{a^2+ab+b^2}{3} - \frac{(a+b)^2}{4} = \frac{(b-a)^2}{12}$$

The /12 comes from the LCD of the 3 (from integrating x²) and 4 (from squaring the mean).

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "χ² is symmetric" | χ² is **right-skewed**, especially for small k. Only approaches symmetric for large k. |
| "χ² can be negative" | Impossible — it's a sum of squares. If you compute a negative test stat, you made an arithmetic error. |
| "size + power = 1" | FALSE. Size and power are computed under different worlds (H₀ true vs H₀ false). They cannot be added. → see [[04_hypothesis_testing]] |
| Confuse F(q,m) with F(m,q) | q = numerator (restrictions), m = denominator (residual df). Order matters! |
| "t-distribution has same tails as Normal" | t has heavier tails. Approaches Normal as df → ∞. |

## Example

**Relationship chain:** Normal → Chi-square → t and F

Z ~ N(0,1) ⟹ Z² ~ χ²(1)
Z₁²+...+Zₖ² ~ χ²(k)
Z/√(χ²(k)/k) ~ t(k)
[χ²(q)/q] / [χ²(m)/m] ~ F(q,m)

---
*Sources: 7898b824 (考試重點整理與英文例題 — chi-square, F-distribution)*
