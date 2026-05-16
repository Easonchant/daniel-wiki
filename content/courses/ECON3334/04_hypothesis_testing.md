# Hypothesis Testing

## Definition

A formal procedure for deciding whether sample data is consistent with a null hypothesis H₀, or provides sufficient evidence to reject it in favour of an alternative H₁.

## Intuition

You assume H₀ is true and ask: "If H₀ were true, how surprising would this data be?" If the answer is "very surprising" (small p-value), you reject H₀.

## Formulas

**t-statistic (testing β₁ = β₁,₀):** → β̂₁ comes from [[05_ols_simple_regression]]; SE from [[01_statistical_inference]]
$$t = \frac{\hat\beta_1 - \beta_{1,0}}{SE(\hat\beta_1)}$$

**95% Confidence Interval:**
$$\hat\beta_1 \pm 1.96 \cdot SE(\hat\beta_1)$$

**p-value**: probability of observing a test statistic at least as extreme as the computed one, assuming H₀ is true.

**Size (α)** = P(Type I error) = P(reject H₀ | H₀ true) — the significance level you choose.

**Power** = 1 − β = P(reject H₀ | H₀ false) = P(correctly rejecting a false H₀).

## Type I vs Type II Error

| | H₀ True | H₀ False |
|---|---|---|
| **Reject H₀** | Type I error (α) — "冤枉好人" | Correct (Power = 1−β) |
| **Fail to reject H₀** | Correct (1−α) | Type II error (β) — "放走壞人" |

## Relationship Between α, β, and n

- **α** is set by the researcher (e.g. 5%). It does **not** depend on sample size.
- **β** (Type II error) **decreases** as n increases: larger n → smaller [[01_statistical_inference|SE]] → larger |t| → easier to correctly reject a false H₀.
- **Tradeoff (fixed n)**: making α smaller (stricter rejection) makes β larger, and vice versa.
- **Solution**: increase n to reduce β without raising α.

## Size vs Power Are NOT Complementary

$$\text{Size} + \text{Power} \neq 1$$

They are computed under **different worlds**: size under H₀ true, power under H₀ false. You cannot add probabilities from different conditional distributions.

What does add to 1:
- α + (1−α) = 1 (in the H₀-true world: either Type I error or correct non-rejection)
- β + (1−β) = 1 (in the H₀-false world: either Type II error or correct rejection)

## Test Size Example

Given a rejection rule |p̂ − 0.4| > 0.01 with n = 1000:

SE = √(0.4×0.6/1000) = 0.01549

Standardize: 0.01/0.01549 = 0.6455

Size = P(|Z| > 0.6455) ≈ 2(1 − Φ(0.6455)) ≈ 0.52

This size is terrible (52% Type I error rate) — the rejection threshold is far too loose.

## CI ↔ Hypothesis Test Equivalence

If the 95% CI for β₁ **excludes zero** → |t| > 1.96 → reject H₀: β₁ = 0 at 5%.
These two statements are **equivalent** — same information, different format.

## Common Traps / Exam Tips

| Mistake                                          | Correction                                                                                                             |
| ------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------- |
| "Larger n reduces both Type I and Type II error" | Larger n reduces **Type II** error (β). Type I error (α) is set by you — it doesn't change with n.                     |
| "size + power = 1"                               | FALSE — different conditional worlds.                                                                                  |
| "Small p-value proves H₀ is false"               | It means data is unlikely *under H₀*. You're rejecting H₀, not proving H₁.                                             |
| "Fail to reject means H₀ is true"                | Only means insufficient evidence against it.                                                                           |
| "Fail to reject means the effect is probably zero" | No — it means insufficient evidence that β ≠ 0. The effect could still exist but be undetectable at this n/α. |
| "Significant at 1% → 99% confident in the conclusion" | **WRONG** — the 1% significance level is the Type I error rate (probability of false rejection), NOT a confidence level about the truth of β ≠ 0. |
| Normal flow vs this-problem flow                 | Normally: set α → derive rejection rule. But sometimes: given a rejection rule → compute its size (which may be huge). |

---
*Sources: 3b7eac27 (SER和SD), 7898b824 (考試重點整理), d11e2c4a (slide concepts)*
