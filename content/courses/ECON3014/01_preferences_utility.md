# Preferences and Utility

## Definition

**Preferences**: a complete and consistent ranking of all possible consumption bundles.

Two axioms that rational preferences must satisfy:
- **Completeness**: for any two bundles A and B, the consumer can always rank them — A ≻ B, B ≻ A, or A ∼ B. No "I don't know."
- **Transitivity**: if A ≿ B and B ≿ C, then A ≿ C. No circular preferences.

## Intuition

Completeness = "you can always choose." Transitivity = "your choices are consistent."

茶餐廳例子：餐牌上有奶茶、檸茶、咖啡。Completeness 要求對每一對都有判斷；Transitivity 要求如果奶茶 ≿ 檸茶 且 檸茶 ≿ 咖啡，就一定要 奶茶 ≿ 咖啡。

## Indifference Curves

A curve connecting all bundles that give the same utility. Key properties:

| Property | Meaning |
|---|---|
| Downward sloping | More of one good → less of the other to keep U constant |
| **Convex to origin** | Reflects "preference for mixtures" — strictly convex preferences |
| Cannot cross | If two ICs crossed, transitivity would be violated |

**Convex to origin** means the IC is "curved up" (concave up, d²x₂/dx₁² > 0). The slope gets less steep as x₁ increases — you're willing to give up less x₂ per unit of x₁.

## MRS (Marginal Rate of Substitution)

$$MRS_{xy} = -\frac{dx_2}{dx_1}\bigg|_{U=\text{const}} = \frac{MU_x}{MU_y}$$

MRS measures how much y you'd give up for one more x, staying on the same IC.

**Diminishing MRS**: as you consume more x and less y, each additional x is worth fewer y → MRS falls. This is what makes ICs convex.

### Cobb-Douglas Example

For $U = C^{1/4} F^{3/4}$:
$$MRS_{CF} = \frac{MU_C}{MU_F} = \frac{\frac{1}{4}C^{-3/4}F^{3/4}}{\frac{3}{4}C^{1/4}F^{-1/4}} = \frac{1}{3}\cdot\frac{F}{C}$$

At optimum, set MRS = price ratio: $\frac{1}{3}\cdot\frac{F}{C} = \frac{P_C}{P_F}$

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "Completeness and transitivity are the same" | Completeness = can compare; Transitivity = consistent ranking |
| "ICs slope upward for normal goods" | Normal ICs slope **downward** (negative slope) |
| "Curved up means concave" | Curved up = convex to origin = concave up mathematically; this is the **normal** case |
| "MRS is the same everywhere on an IC" | MRS changes along the IC (diminishing MRS for convex preferences) |

## Related Notes

- [[02_budget_constraint_optimization]] — MRS = price ratio at optimum
- [[04_corner_solutions]] — when optimum is at a boundary (MRS ≠ price ratio)
- [[05_income_substitution_effects]] — how IC shape determines substitution effect
- [[../ECON3334/05_ols_simple_regression]] — Cobb-Douglas utility uses similar log-linear structure

---
*Sources: 94764283 (curved up/down), 7fa33bb5 (completeness vs transitivity, MRS calculation)*
