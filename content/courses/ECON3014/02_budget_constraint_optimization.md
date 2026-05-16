# Budget Constraint and Consumer Optimization

## Definition

**Budget constraint**: $P_x \cdot x + P_y \cdot y = m$ (income = expenditure on all goods).

**Utility maximization**: choose $(x, y)$ on the budget line that reaches the highest IC.

## Intuition

The budget line shows what you *can* afford; ICs show what you *want*. Optimum is where the highest IC just touches the budget line — tangency.

## The Optimality Condition

At an interior optimum, the IC and budget line are tangent:

$$MRS = \frac{P_x}{P_y} \quad \Longleftrightarrow \quad \frac{MU_x}{MU_y} = \frac{P_x}{P_y} \quad \Longleftrightarrow \quad \frac{MU_x}{P_x} = \frac{MU_y}{P_y}$$

**Interpretation**: bang-per-buck must be equal across all goods. If MU_x/P_x > MU_y/P_y, reallocate spending toward x until equality holds.

### How to use: MRS < price ratio

If $\frac{MU_x}{MU_y} < \frac{P_x}{P_y}$, then x gives **less bang per buck** than y:

| Variable | Direction | Marginal Utility |
|---|---|---|
| $x$ consumed | ↓ decrease | $MU_x$ ↑ rises |
| $y$ consumed | ↑ increase | $MU_y$ ↓ falls |

Continue until $MU_x/MU_y = P_x/P_y$.

## Budget Line Rotation (Price or Tax Change)

When $P_x$ changes to $P_x'$:
- Budget line **rotates** around the y-intercept (m/P_y stays fixed)
- Slope changes from $-P_x/P_y$ to $-P_x'/P_y$
- New optimum found by same MRS = new price ratio condition

**Tax example** (25% flat tax on sales): effective price received = $P_x(1-t)$, slope = $-(1-t)P_x/P_y$.

## Formula Summary

| Item | Formula |
|---|---|
| Budget line | $P_x x + P_y y = m$ |
| Optimality (interior) | $MU_x/MU_y = P_x/P_y$ |
| Tangency condition | MRS = slope of budget line |
| y-intercept | $m/P_y$ |
| x-intercept | $m/P_x$ |
| Slope | $-P_x/P_y$ |

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "MRS = price ratio is always the condition" | Only for **interior** solutions; at corner, check inequality direction |
| "Budget line rotates around the origin" | No — rotates around the **intercept on the unchanged axis** |
| "MRS < P_x/P_y → consume more x" | No — MRS < price ratio means x is relatively **expensive** → consume **less** x, **more** y |
| "Tax on income and tax on price are equivalent" | Not always — depends on substitution effects |

## Example: Budget Line Crossing

If old and new budget lines cross at a point, the consumer's choice at that crossing point signals whether to move left or right based on MRS vs new price ratio.

Example: old optimum at (14, 7.5) with MRS = 0.5. New budget line slope = −0.75. Since MRS = 0.5 < 0.75 = new price ratio, x (wine) is relatively expensive → sell more wine, buy more cheese.

## Related Notes

- [[01_preferences_utility]] — MRS comes from IC shape
- [[04_corner_solutions]] — when interior optimum fails
- [[05_income_substitution_effects]] — how budget line shifts decompose into income and substitution effects

---
*Sources: b9edb2c3 (budget line rotation, MRS = price ratio, tax analysis), 7fa33bb5 (MRS tangency)*
