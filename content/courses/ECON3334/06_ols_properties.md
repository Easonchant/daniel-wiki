# OLS Algebraic Properties

## Definition

Properties that hold by construction whenever OLS is applied to a regression with an intercept — they follow directly from the first-order conditions (FOC) of minimizing SSR.

## Key Properties

### 1. Residuals Sum to Zero
$$\sum_{i=1}^n \hat u_i = 0$$

**Proof**: The intercept FOC is $-2\sum(Y_i - \hat\beta_0 - \hat\beta_1 X_i) = 0$, which is exactly $\sum \hat u_i = 0$.

### 2. Residuals Uncorrelated with X
$$\sum_{i=1}^n \hat u_i X_i = 0$$

**Proof**: The slope FOC is $-2\sum X_i(Y_i - \hat\beta_0 - \hat\beta_1 X_i) = 0$, i.e. $\sum \hat u_i X_i = 0$.

### 3. Regression Line Passes Through (X̄, Ȳ)
$$\bar Y = \hat\beta_0 + \hat\beta_1 \bar X$$

**Proof**: Divide $\sum \hat u_i = 0$ by n:
$$\bar Y - \hat\beta_0 - \hat\beta_1 \bar X = 0 \implies \bar Y = \hat\beta_0 + \hat\beta_1 \bar X$$

**Use in exam**: If you know β̂₀, β̂₁, and X̄, you can compute Ȳ directly by plugging X̄ into the regression line — no need to sum all Yᵢ.

### 4. TSS = ESS + SSR → formulas defined in [[05_ols_simple_regression]]
$$\sum(Y_i - \bar Y)^2 = \sum(\hat Y_i - \bar Y)^2 + \sum \hat u_i^2$$

**Proof sketch**:
- Split: $Y_i - \bar Y = \hat u_i + (\hat Y_i - \bar Y)$
- Square and sum: cross term $2\sum\hat u_i(\hat Y_i - \bar Y)$ = 0

**Why does the cross term vanish?** Because $\hat Y_i = \hat\beta_0 + \hat\beta_1 X_i$:
$$\sum\hat u_i \hat Y_i = \hat\beta_0 \underbrace{\sum\hat u_i}_{=0} + \hat\beta_1 \underbrace{\sum\hat u_i X_i}_{=0} = 0$$
$$\sum \hat u_i(\hat Y_i - \bar Y) = 0 - \bar Y \cdot 0 = 0$$

### 5. E(u|X) = 0 Implies E(u·h(X)) = 0 for Any h

**Proof** (using Law of Iterated Expectations → see [[01_statistical_inference]]):
$$E(u \cdot h(X)) = E[E(u \cdot h(X) | X)] = E[h(X) \cdot E(u|X)] = E[h(X) \cdot 0] = 0$$

**Implication**: E(u|X)=0 is a stronger assumption than just E(uX)=0. It guarantees u is uncorrelated with **any** function of X (X², log(X), etc.), not just X itself.

### 6. E(u) = 0 Follows from E(u|X) = 0

$$E(u) = E[E(u|X)] = E[0] = 0$$

E(u) = 0 is the special case h(X) = 1. Note: this also follows mechanically whenever the model has an intercept.

## LSA (Least Squares Assumptions)

For OLS to be **unbiased and consistent**:

**LSA1**: $E(u_i|X_i) = 0$ — conditional mean zero (key! violated by [[08_causal_inference|OVB]])
**LSA2**: $(X_i, Y_i)$ iid — independent and identically distributed → see [[01_statistical_inference]]
**LSA3**: Large outliers are unlikely — finite 4th moments

These guarantee BLUE (Best Linear Unbiased Estimator) via Gauss-Markov theorem. Violated by [[07_heteroskedasticity|heteroskedasticity]] (loses efficiency, not unbiasedness).

**Extended assumptions for inference:**

**LSA4**: No perfect multicollinearity — required for OLS to be computable in multiple regression (singular matrix otherwise)

**LSA5**: Homoskedasticity — $\text{Var}(u_i|X_i) = \sigma^2$ (constant). Required for the homoskedasticity-only SE formula and F-stat to be valid.

**LSA6**: $u_i|X_i \sim \text{Normal}$ — required for **exact** t and F distributions in **finite** samples.

### LSA6 and the F-test: Key Nuance

| Condition | Homo-F stat (R² formula) |
|---|---|
| LSA1–4 + LSA5 + LSA6 | Exactly $F_{q,\,n-k-1}$ for **any n** |
| LSA1–4 + LSA5 + no LSA6, **large n** | CLT → approximately $\chi^2_q/q$; still usable |
| LSA1–4 + LSA5 + no LSA6, **small n** | Distribution not reliable; critical values invalid |
| LSA1–4 only (robust F-stat) | Asymptotically valid for **any n** (large); no LSA5/6 needed |

**Bottom line**: LSA6 is NOT required if n is large (CLT handles it). The critical divide is **LSA5** (homoskedasticity), not LSA6.

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| $\sum\hat u_i \hat Y_i \neq (\sum\hat u_i)(\sum\hat Y_i)$ | Distributing summation across a product is not valid. Must expand $\hat Y_i$ and use the two normal equations separately. |
| "OLS line doesn't pass through sample means" | It always does when there's an intercept — from the FOC. |
| "Cannot recover Ȳ from regression output alone" | You can: plug X̄ into $\hat\beta_0 + \hat\beta_1 X̄ = \bar Y$. |
| "E(u|X)=0 is the same as E(uX)=0" | E(u|X)=0 is strictly stronger — it implies E(u·h(X))=0 for all h. |

---
*Sources: 3f1da3b1 (TSS=ESS+SSR proof), 3b7eac27 (E(uX)=0), 8267b291 and 1a5111db (Ch.4 answers — OLS line through means)*
