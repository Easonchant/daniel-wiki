# Production Theory

## Definition

**Production function**: $Q = f(L, K)$ — maps inputs (labor L, capital K) to output Q.

**Marginal product**: additional output from one more unit of input, holding other inputs constant.

$$MP_L = \frac{\partial Q}{\partial L}, \qquad MP_K = \frac{\partial Q}{\partial K}$$

## Cobb-Douglas: $f(L, K) = AL^\alpha K^\beta$

$$MP_L = \alpha A L^{\alpha-1} K^\beta, \qquad MP_K = \beta A L^\alpha K^{\beta-1}$$

**Diminishing marginal returns** (α, β ∈ (0, 1)):

$$\frac{\partial MP_L}{\partial L} = \alpha(\alpha-1) A L^{\alpha-2} K^\beta < 0 \quad \text{(since } \alpha-1 < 0\text{)}$$

Use **strict** inequality (<, not ≤) because α ∈ (0, 1) open interval — α − 1 can never equal 0.

## MRTS (Marginal Rate of Technical Substitution)

$$MRTS_{LK} = \frac{MP_L}{MP_K} = \frac{\alpha K}{\beta L}$$

The rate at which you can substitute K for L while keeping Q constant. Analogous to MRS in consumer theory.

At a cost-minimizing input combination (isoquant tangent to isocost):
$$\frac{MP_L}{MP_K} = \frac{w}{r}$$

## Returns to Scale

Scale all inputs by factor t: $f(tL, tK)$

| Result | Name | Example |
|---|---|---|
| $f(tL, tK) = t \cdot f(L, K)$ | Constant returns to scale (CRS) | $\alpha + \beta = 1$ |
| $f(tL, tK) > t \cdot f(L, K)$ | Increasing returns to scale (IRS) | $\alpha + \beta > 1$ |
| $f(tL, tK) < t \cdot f(L, K)$ | Decreasing returns to scale (DRS) | $\alpha + \beta < 1$ |

For Cobb-Douglas: $f(tL, tK) = A(tL)^\alpha(tK)^\beta = t^{\alpha+\beta} \cdot f(L, K)$.

**Returns to scale ≠ diminishing marginal returns**: You can have DRS overall but still diminishing returns to each individual input.

## Average Product

$$AP_L = \frac{Q}{L} = \frac{f(L,K)}{L}$$

AP_L is maximized when $MP_L = AP_L$ (standard calculus condition).

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "Diminishing returns = decreasing returns to scale" | Diminishing returns applies to **individual inputs**; returns to scale applies to **all inputs** simultaneously |
| "α − 1 ≤ 0" (weak inequality) | Should be **strict**: α ∈ (0, 1) open interval → α − 1 ∈ (−1, 0) → strictly negative |
| "MRTS is always −α/β" | MRTS = αK/(βL) — depends on the **K/L ratio** at that point |
| "Diminishing MP means decreasing returns to scale" | Not necessarily — e.g., α = β = 0.6 gives diminishing MP for each input but IRS overall |
| "Higher L always means lower AP_L" | AP_L peaks at the L where MP_L = AP_L, then declines |

## Related Notes

- [[01_preferences_utility]] — MRTS is the production analog of MRS
- [[07_monopoly]] — profit-maximizing firm uses MC; production theory underpins MC shape
- [[../ECON3334/05_ols_simple_regression]] — production functions often estimated using OLS

---
*Sources: 9d591144 (MP_L, MP_K, MRTS derivation), 1f3dfd8e (strict inequalities, returns to scale phrasing)*
