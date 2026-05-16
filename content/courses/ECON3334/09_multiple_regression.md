# Multiple Regression

## Definition

Regression with k regressors: $Y = \beta_0 + \beta_1 X_1 + \beta_2 X_2 + \cdots + \beta_k X_k + u$

Each β̂ᵢ estimates the **partial effect** of Xᵢ on Y, holding all other regressors constant.

## Measures of Fit

| Measure | Formula | Range | Purpose |
|---|---|---|---|
| **R²** | $1 - SSR/TSS$ | [0, 1] | Fraction of Y variance explained |
| **Adjusted R²** ($\bar R^2$) | $1 - \frac{n-1}{n-k-1}\cdot\frac{SSR}{TSS}$ | can be < 0 | R² penalized for adding regressors |
| **SER** | $\sqrt{SSR/(n-k-1)}$ | ≥ 0, same units as Y | Typical residual size |

Note: In multiple regression, denominator of [[05_ols_simple_regression|SER]] changes from (n−2) to (n−k−1).

## Why Adjusted R²?

Ordinary R² **mechanically increases** whenever you add a regressor, even a useless one (because adding a variable can only reduce SSR or keep it the same). 

$\bar R^2$ penalizes for spending degrees of freedom — it only rises when the added variable earns its keep.

**$\bar R^2$ can go negative** when regressors explain very little and k is large relative to n.

Example: n = 20, k = 5, R² = 0.10:
$$\bar R^2 = 1 - \frac{19}{14}(0.90) = 1 - 1.221 = -0.221$$

Negative $\bar R^2$ means your model is **worse than just predicting Ȳ for everyone**.

## Multicollinearity

**Definition**: two or more regressors are highly correlated with each other.

**What it causes:**
- Large standard errors on affected coefficients
- Wide confidence intervals
- Individual coefficients unstable and unreliable

**What it does NOT cause:**
- Does NOT violate [[06_ols_properties|LSA]] 1–4
- β̂ is still **unbiased and consistent**
- Overall R² can still be high
- Predictions of Y can still be fine

**Perfect multicollinearity**: one regressor is an exact linear function of another (e.g., including income in both HKD and USD). OLS **cannot run** — matrix is singular. This **does** violate LSA.

**Imperfect multicollinearity**: regressors highly but not perfectly correlated. OLS works fine, just large SEs. This is the common real-world case.

**Detection**: high correlation between regressors + high R² overall + insignificant individual coefficients.

### R₁² and Which Correlations Actually Matter

Variance of β̂₁ in multiple regression:
$$\text{Var}(\hat\beta_1) \propto \frac{1}{1 - R_1^2}$$

where $R_1^2$ = R² from regressing **X₁ on all other regressors** (not the main regression R²).

**Implication**: high correlation between two *control variables* (X₂ ↔ X₃) does NOT inflate SE(β̂₁) unless those controls also strongly predict X₁. What matters is whether X₁ itself is predictable from the controls.

Example: If X₁ = SchoolBanding and X₂ = StudyTime, X₃ = HWTime with corr(X₂,X₃) = 0.95, SE(β̂₁) only inflates if SchoolBanding is also predictable from StudyTime/HWTime. Correlation between the controls alone does not threaten the precision of the variable of interest.

## Frisch-Waugh (Partialling-Out) Interpretation → see also [[08_causal_inference|selection on observables]]

β̂₁ in the multiple regression = slope from regressing Y on the **residuals** from regressing X₁ on all other regressors. In other words, OLS for β̂₁ uses only the part of X₁ that is **orthogonal to all other controls**.

This is why "holding other variables constant" has precise mathematical meaning — it's not just a metaphor.

## CI for Predicted Change ΔŶ

**Single regressor changes by Δx:**
$$\Delta\hat Y = \hat\beta_j \cdot \Delta x, \quad CI = \hat\beta_j \cdot \Delta x \pm 1.96 \cdot SE(\hat\beta_j) \cdot |\Delta x|$$

**Multiple regressors change simultaneously:**
$$\Delta\hat Y = \sum_j c_j \hat\beta_j$$
$$SE(\Delta\hat Y) = \sqrt{\sum_j c_j^2 SE(\hat\beta_j)^2 + 2\sum_{j<k}c_j c_k \widehat{\text{Cov}}(\hat\beta_j, \hat\beta_k)}$$

The covariance term is essential and is **not** shown in standard regression output tables.

## t-test in Multiple Regression

$$t = \frac{\hat\beta_j - \beta_{j,0}}{SE(\hat\beta_j)}$$

For the joint test that multiple coefficients are zero simultaneously, use the **F-test** (→ [[03_distributions]] for F distribution; [[04_hypothesis_testing]] for Type I error inflation):

$$F = \frac{(SSR_r - SSR_{ur})/q}{SSR_{ur}/(n-k-1)}$$

where q = number of restrictions, SSRᵣ from restricted model, SSRᵤᵣ from unrestricted.

**Interpreting F-test results:**
- **Reject H₀**: at least one restricted coefficient is nonzero in the population. Follow up with individual t-tests to identify which one. Under imperfect multicollinearity, individual t-stats may still be insignificant even after joint rejection.
- **Fail to reject H₀**: insufficient evidence of joint effect. Does NOT mean effects are zero.

## Variable Selection vs. Hypothesis Testing

Two completely different questions:

| Question | Basis | When |
|---|---|---|
| Which regressors to include? | Economic theory + OVB logic | Before seeing data |
| Are the effects statistically significant? | t / F tests | After regression is run |

**Never drop a control variable because its t-stat is small.** If it correlates with both X₁ and Y, removing it introduces [[08_causal_inference|OVB]] — bias is worse than inflated SE.

t/F tests answer: "given that these variables belong in the model, is there statistical evidence the population effects are nonzero?" This is a research question, not a model-building decision.

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "$\bar R^2$ is always between 0 and 1" | Only R² has that guarantee. $\bar R^2$ can be negative. |
| "Adding regressors never hurts" | It hurts $\bar R^2$ if the variable doesn't improve the model enough to offset the df penalty. |
| "Multicollinearity biases the estimator" | No — multicollinearity only inflates variance ([[07_heteroskedasticity\|SE]]). β̂ is still unbiased (see [[06_ols_properties]]). |
| "t-test on each β individually is equivalent to joint F-test" | No — multiple individual [[04_hypothesis_testing\|t-tests]] inflate Type I error. Use F-test for joint hypotheses. |
| Project STAR finding | "Regular + aide" has t ≈ 0.5 (insignificant). Adding a teacher's aide has no detectable effect. **Class size** matters; **aides** do not. |
| "Drop X₂ because its t-stat is insignificant" | Only valid if X₂ is not a needed control. If X₂ prevents OVB, keep it regardless of its t-stat. |
| "High corr(X₂, X₃) inflates SE(β̂₁)" | Only if X₂ and X₃ also predict **X₁**. Correlation between controls alone doesn't threaten β̂₁ precision. |
| "Rejecting F at 1% → 99% confident both β₁ ≠ 0" | Wrong twice: (1) F rejects means **at least one** β ≠ 0, not both; (2) significance level ≠ confidence level. |

---
*Sources: b6b32a74 (Chapter 6 — measures of fit, OVB, multicollinearity, CI for ΔŶ), 0647ae2f (multiple regression mechanics), 76fc196d (variable selection vs inference, R₁² explanation)*
