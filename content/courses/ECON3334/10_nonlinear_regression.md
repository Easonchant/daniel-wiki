# Non-linear Regression (Ch.8)

## Definition
All non-linear techniques use linear regression tools to model a non-linear world. The core shift: marginal effects are no longer constant — they depend on X.

## Intuition
In a linear model, β₁ = constant slope. In non-linear models, the slope changes with X (e.g. income's effect on test scores is larger at low income than at high income). Individual coefficients cannot be interpreted alone — you must use the **before-and-after method**.

---

## Before-and-After Method (Key Concept 8.1)

For any non-linear model Y = f(X₁, X₂, …, Xk) + u:

$$\Delta Y = f(X_1 + \Delta X_1, X_2, \ldots, X_k) - f(X_1, X_2, \ldots, X_k)$$

Steps:
1. Compute Ŷ_before (plug in baseline X values)
2. Compute Ŷ_after (plug in X+ΔX)
3. Take the difference

**Why individual coefficients can't be interpreted:** In a polynomial Y = β₀ + β₁X + β₂X², the marginal effect is ∂Y/∂X = β₁ + 2β₂X. X² moves whenever X moves — you can't hold X² constant while varying X. So β₁ alone is only the slope at X=0.

**dy/dx vs before-and-after:** dy/dx gives the instantaneous slope (approximate for finite Δ); before-and-after gives the exact answer for any size change. For policy questions (e.g. "income from $10k to $40k"), always use before-and-after.

**LSA note:** Same as Ch.7 (LSA1–4). LSA4 (no perfect multicollinearity) must be checked case-by-case — X and X² are correlated but not perfectly linearly dependent.

---

## Polynomial Regression

$$Y = \beta_0 + \beta_1 X + \beta_2 X^2 + \cdots + \beta_r X^r + u$$

Estimated by OLS treating X, X², …, Xr as r separate regressors.

### Choosing polynomial order r

| Test | H₀ | When to use |
|------|----|-------------|
| **F-test (joint)** | β₂ = 0 AND β₃ = 0 | Is the relationship at all non-linear (vs. linear)? |
| **t-test (single)** | β₃ = 0 | Is a cubic term needed (given quadratic is already in)? |

Rule: "Is THIS particular degree needed?" → t-test. "Are any higher-degree terms needed at all?" → joint F-test.

Practical: r rarely exceeds 3.

---

## Log Transformations

Core math: ln(x + Δx) − ln(x) ≈ Δx/x for small Δx/x.

| Specification | Equation | β₁ interpretation | Conversion rule |
|---|---|---|---|
| **Linear-log** | Y = β₀ + β₁ ln(X) + u | Y changes by **0.01·β₁ units** when X rises 1% | 1% = 0.01, multiply by 0.01 |
| **Log-linear** | ln(Y) = β₀ + β₁ X + u | Y changes by **100·β₁ %** when X rises by 1 unit | β₁ is in fraction → multiply by 100 |
| **Log-log** | ln(Y) = β₀ + β₁ ln(X) + u | Y changes by **β₁ %** when X rises 1% (**elasticity**) | No conversion needed |

**Memory rule:** Count the ln signs.
- Zero ln → no percent concept
- One ln (on LHS or RHS) → need ×100 or ×0.01
- Two ln (both sides) → β₁ already is elasticity

### Why log-linear gives approximate %

From ln(Y₁) − ln(Y₀) = β₁, using ln(1 + ΔY/Y) ≈ ΔY/Y for small changes → ΔY/Y ≈ β₁ → percentage change = 100·β₁.

---

## Control Variables vs Polynomial/Log vs Interaction

These are **three independent design decisions**:

| Purpose | Tool | Question it answers |
|---|---|---|
| Avoid OVB | Control variable | Is W a confounder (affects Y AND correlates with X)? |
| Capture non-linear shape | Polynomial / Log | Does the marginal effect change with X level? |
| Allow heterogeneous effects | Interaction term | Does the effect of X on Y depend on another variable W? |

A single regression can (and often should) do all three simultaneously.

---

## Interaction Terms

### General model (continuous × continuous or continuous × dummy)

$$Y = \beta_0 + \beta_1 X + \beta_2 W + \beta_3 (X \cdot W) + u$$

$$\boxed{\frac{\partial Y}{\partial X} = \beta_1 + \beta_3 W}$$

The effect of X depends on W. Symmetrically, ∂Y/∂W = β₂ + β₃ X.

### Coefficient interpretations

| Coefficient | Exact meaning |
|---|---|
| β₀ | E(Y \| X=0, W=0) |
| β₁ | Effect of X when **W = 0** |
| β₂ | Effect of W when **X = 0** |
| β₃ | Extra effect of X per unit increase in W (or vice versa) |

**Common exam trap:** β₁ is NOT the overall effect of X — it's only the slope when W = 0.

### Foolproof method for continuous × dummy

For Y = β₀ + β₁ X + β₂ D + β₃(X·D):

1. Write out both regression lines:
   - D=0: Y = β₀ + β₁ X → intercept β₀, slope β₁
   - D=1: Y = (β₀+β₂) + (β₁+β₃) X → intercept β₀+β₂, slope β₁+β₃
2. Plug in numbers, read the slopes

Always write both complete lines — sign errors have no place to hide.

### Multicollinearity between W and XW

W and XW are highly correlated → individual t-tests may fail to reject even when W and XW jointly matter. Signature pattern: **individually insignificant t-stats + jointly significant F-test = multicollinearity**. Multicollinearity inflates SE but does NOT affect E(β̂) — estimates are still unbiased, just imprecise.

### SE of a linear combination

For β̂₁ + β̂₃·W (effect of X at a given W value):

$$SE(\hat\beta_1 + W\hat\beta_3) = \sqrt{SE(\hat\beta_1)^2 + W^2 \cdot SE(\hat\beta_3)^2 + 2W \cdot \widehat{\text{Cov}}(\hat\beta_1, \hat\beta_3)}$$

If the covariance is negative, ignoring it **overestimates** SE (→ t-stat underestimated → may fail to reject incorrectly).

---

## Binary Outcome Models

### LPM (Linear Probability Model)

$$\widehat{Pr}(Y=1 | X) = \hat\beta_0 + \hat\beta_1 X$$

**Structural defect:** Linear function is unbounded (range = ℝ), but probability must be in [0,1]. For extreme X, predicted probability can exceed 1 or fall below 0 — violates probability axioms.

β̂₁ = constant marginal effect on probability.

### Probit

$$\Pr(Y=1 | X) = \Phi(\underbrace{\beta_0 + \beta_1 X}_{z\text{-index}})$$

**z-index** = the linear composite β₀ + β₁X — a raw "propensity score" that can be any real number. Φ(·) (standard normal CDF) converts it to [0,1].

**Marginal effect (chain rule):**

$$\frac{\partial \Pr}{\partial X} = \phi(z) \cdot \beta_1$$

where φ(z) is the standard normal PDF evaluated at z. This is **NOT constant** — it varies with X:
- Near z = 0 (S-curve midpoint, Pr ≈ 0.5): φ(z) ≈ 0.40 → largest marginal effect
- In tails (z → ±∞, Pr → 0 or 1): φ(z) → 0 → marginal effect → 0

**β₁ in probit** = slope of the z-index, not slope of the probability. To interpret the effect on probability, compute φ(z)·β₁ at a specified baseline X.

---

## Common Traps / Exam Tips

| Trap | Correct |
|---|---|
| Interpret β₁ directly in polynomial | Use before-and-after at specific X values |
| "1% increase in X → β₁ units change" in linear-log | 1% = 0.01 → change = **0.01·β₁** |
| β₁ = 0.10 in log-linear = "0.1%" | β₁ = 0.10 is a decimal fraction → **10%** (multiply by 100) |
| β₁ in interaction = overall effect of X | β₁ = effect only when **W = 0** |
| H₀ for interaction test uses β̂ | H₀ states population parameter: **β₃ = 0**, not β̂₃ = 0 |
| "W is just a control, no need for interaction" | Control (OVB) and interaction (heterogeneous effects) are **independent decisions** |
| "Individual insignificant t → drop both W and XW" | Multicollinearity → use joint F-test to test both simultaneously |
| β₁ in probit = marginal effect on probability | β₁ = effect on **z-index**; effect on probability = **φ(z)·β₁** |
| Choosing polynomial order r with single t-test for joint nullity | "Is the relationship non-linear at all?" → **F-test** (joint β₂=β₃=0) |

---

## Related Notes
- [[04_hypothesis_testing]] — t-test vs F-test, distribution under H₀
- [[08_causal_inference]] — LSA1, OVB, E(u|X)=0
- [[09_multiple_regression]] — multicollinearity, SE inflation, variable selection
