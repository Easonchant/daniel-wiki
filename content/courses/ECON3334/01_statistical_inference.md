# Statistical Inference: LLN, CLT, SE, Estimator Properties

## Definition

Statistical inference uses a **sample** to make claims about an unknown **population parameter**. Three pillars underpin it:
- **LLN (Law of Large Numbers)**: the sample mean converges to the true population mean as n → ∞
- **CLT (Central Limit Theorem)**: the distribution of the sample mean is approximately Normal for large n, regardless of the population's shape
- **SE (Standard Error)**: measures how much an estimator jumps around across different samples

## Intuition

LLN = why sampling works at all. CLT = why we can do [[04_hypothesis_testing|hypothesis tests]] using Normal tables. SE = how precise our estimator is (shrinks as n grows; see [[02_variance_rules]] for Var(Ȳ) = σ²/n).

## Formulas

$$SE(\bar{Y}) = \frac{\sigma_Y}{\sqrt{n}}$$

When σ is unknown, use the sample standard deviation:

$$s_Y = \sqrt{\frac{1}{n-1}\sum_{i=1}^n (Y_i - \bar{Y})^2}$$

**Estimator properties:**
- **Unbiased**: $E(\hat\theta) = \theta$ (correct on average)
- **Consistent**: $\hat\theta \xrightarrow{p} \theta$ as $n \to \infty$ (converges to truth)
- **Efficient**: minimum variance among unbiased estimators

Note: $E(s_Y) < \sigma_Y$ (sample SD slightly underestimates population SD)

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "SE and SD are the same thing" | SD measures spread of individual observations; SE measures precision of an estimator. SE shrinks as n grows — SD does not. |
| "95% CI means 95% chance μ is inside" | True μ is fixed. The 95% refers to the *procedure*: 95% of all such CIs from repeated sampling will contain μ. |
| "Fail to reject H₀ means H₀ is true" | Only means data insufficient to disprove it. |
| "CLT requires normal data" | CLT applies regardless of population shape. |
| "Consistent = unbiased" | Not the same. Unbiased: correct in expectation at any n. Consistent: converges to truth only as n → ∞. A biased estimator can still be consistent. |

## Example

> Population: wages. True mean μ unknown, σ = 10. Draw n = 100, get ȳ = 52.

**SE** = 10/√100 = 1.0

**95% CI**: 52 ± 1.96 × 1.0 = [50.04, 53.96] → see [[04_hypothesis_testing]] for CI ↔ test equivalence

**Test H₀: μ = 50**:
$$z = \frac{52 - 50}{1.0} = 2.0$$
|2.0| > 1.96 → **Reject H₀** at 5% significance level.

---
*Sources: be44169a (Making sense of ideas), 3b7eac27 (SER和SD的区别), cfc30803 (Exam prep)*
