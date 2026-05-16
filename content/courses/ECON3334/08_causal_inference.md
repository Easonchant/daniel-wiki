# Causal Inference and Omitted Variable Bias

## Definition

**Causal effect**: the effect of X on Y holding everything else constant (ceteris paribus).

**OVB (Omitted Variable Bias)**: bias in β̂₁ caused by excluding a variable from the regression that (1) affects Y and (2) is correlated with X.

## Correlation vs Causation

Econometrics distinguishes three uses of regression:
1. **Forecasting**: what predicts Y? (no causal claim needed)
2. **Causal analysis**: does X *cause* Y? (needs ceteris paribus)
3. **Structural estimation**: estimate model parameters

Classic example: umbrellas predict rain, but umbrellas don't *cause* rain. Seeing umbrellas is useful for forecasting; it's not a causal relationship.

## RCT (Randomized Controlled Trial)

The gold standard for causal identification. Random assignment of X ensures:
- X is independent of all other factors (observed and unobserved)
- E(u|X) = E(u) = 0 ([[06_ols_properties|LSA1]] holds by design)
- [[05_ols_simple_regression|β̂₁]] estimates the true causal effect without bias

**Why RCT works**: random assignment breaks the link between X and u — motivation, ability, background are uncorrelated with X by construction.

## OVB Formula

When you omit variable W₂ from the regression:
$$\text{bias}(\hat\beta_1) = \beta_2 \cdot \tilde\delta_1$$

where:
- β₂ = true effect of the omitted variable (W₂) on Y
- $\tilde\delta_1$ = coefficient from regressing the omitted variable (W₂) on the included regressor (X)

**Sign analysis** (just track + and − of the two terms):

| β₂ | $\tilde\delta_1$ | Bias direction |
|---|---|---|
| + | + | Upward (overestimate) |
| − | − | Upward (overestimate) |
| + | − | Downward (underestimate) |
| − | + | Downward (underestimate) |

**Example**: private school effect on test scores, omitting class size.
- β₂ (class size → test score): negative (bigger classes hurt)
- $\tilde\delta_1$ (class size ~ private school): negative (private schools have smaller classes)
- Bias = (−)(−) = **positive** → private school effect is overestimated

## Does More Data Fix OVB?

**No.** OVB violates [[06_ols_properties|LSA1]]: E(u|X) ≠ 0.

- More data (larger n) reduces the **variance** of β̂₁ (tighter CI, smaller [[01_statistical_inference|SE]])
- But the estimator converges to the **wrong number** — you're precisely pinning down a biased value

Larger n makes OVB *look* more confident, not less biased.

## Selection on Observables (Control Strategy)

When RCT is impossible, the next best approach is to include observable confounders W in the regression:

$$Y = \beta_0 + \beta_1 X + \gamma W + e$$

**Interpretation of β̂₁**: effect of X on Y among people with the **same W** (e.g., same age, gender, background).

**[[09_multiple_regression|Frisch-Waugh]] interpretation**: OLS estimates β̂₁ by:
1. Regress X on W → get residuals (part of X not explained by W)
2. Regress Y on those residuals → that slope is β̂₁

So β̂₁ only uses variation in X that is "orthogonal to" (independent of) W.

**Key assumption**: after controlling for W, the remaining variation in X is uncorrelated with the unobservable error e. If unobserved factors (motivation, ability) still correlate with X after controlling for W, bias remains → need IV or other methods.

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "Larger n fixes OVB" | No — OVB is a consistency failure, not a precision issue. |
| "Correlation implies causation" | Classic fallacy. Need ceteris paribus + correct identification strategy. |
| "Including controls always reduces bias" | Only if the controls you add absorb the relevant omitted variables. Bad controls can introduce new bias. |
| "Proxy variables fully solve OVB" | Not generally — only if the proxy perfectly captures the omitted variable. |
| OVB sign direction | Use the formula: bias = β₂ × $\tilde\delta_1$. Track signs carefully. |

## Exam Practice: OVB Sign Direction

**Problem**: Regression of test scores on nap time. Omitted variable: student innate ability.
- β₂ (ability → test score): **positive**
- $\tilde\delta_1$ (ability ~ nap time): **ambiguous** (no reason to assume smart kids nap more)
- If no correlation: no bias
- If positive correlation (smart kids take longer naps): upward bias

---
*Sources: 0647ae2f (Explanation request — causal inference, selection on observables), b6b32a74 (OVB private school example), 7898b824 (Chapter 1 exam prep — RCT, ceteris paribus)*
