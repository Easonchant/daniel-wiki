# Income and Substitution Effects

## Definition

When $P_x$ falls, the total change in demand for x decomposes into:

- **Substitution effect**: x is now relatively cheaper → substitute toward x (always non-negative for price decrease)
- **Income effect**: lower price = higher real income → buy more normal good, less inferior good

## Two Decomposition Methods

| Method | "Compensation" Definition | Compensated Bundle |
|---|---|---|
| **Slutsky** | Restore to original bundle (same point) | Bundle at old prices that person could just afford |
| **Hicksian** | Restore to original utility level (same IC) | Cheapest bundle achieving original utility at new prices |

Both give the same **sign** for substitution effect. Slutsky sub-effect is usually slightly larger in magnitude than Hicksian.

## Perfect Complements: Substitution Effect = 0

$U = \min(ax, by)$ — L-shaped ICs.

**Why sub-effect = 0**: Rational consumption is always at the "kink" of the L (fixed ratio $ax = by$). Price change shifts the budget line, but the optimal point moves *along the kink line*, not across ICs.

Both Slutsky and Hicksian agree: substitution effect = 0, entire effect is income effect.

Example: left and right shoes ($U = \min(L, R)$). Even if right shoes get cheaper, you won't buy more right shoes without more left shoes — they're only useful together.

## Perfect Substitutes: Substitution Effect is Everything (Often)

$U = ax + by$ — straight-line ICs.

When $P_x/P_y \neq a/b$: consumer buys **only one** of the two goods (corner solution). A price change that crosses the threshold causes the consumer to switch entirely → huge substitution effect. Income effect is typically small relative to substitution effect.

## Hicksian vs Slutsky: Which to Use?

| Scenario | Use |
|---|---|
| "Hold utility constant" | Hicksian |
| "Hold purchasing power constant (can afford old bundle)" | Slutsky |
| Most ECON3014 exam questions | Usually Slutsky unless stated otherwise |

## Formula (Slutsky Decomposition)

Total effect = Substitution effect + Income effect

$$\frac{\partial x}{\partial P_x} = \underbrace{\frac{\partial x^c}{\partial P_x}}_{\leq 0} - \underbrace{x \cdot \frac{\partial x}{\partial m}}_{\text{income effect}}$$

where $x^c$ is the compensated (Hicksian) demand.

## Giffen Good

When income effect is negative and large enough to dominate: $\frac{\partial x}{\partial m} < 0$ (inferior good) and the income effect $> |$substitution effect$|$ → demand slopes **upward**. This is the only case where total $\partial x / \partial P_x > 0$.

## Common Traps / Exam Tips

| Mistake                                                    | Correction                                                                                   |
| ---------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| "Perfect complements have a large substitution effect"     | Zero substitution effect — only income effect                                                |
| "Hicksian and Slutsky always give different answers"       | For perfect complements, they give the **same** answer (both sub-effects = 0)                |
| "Substitution effect can be positive (for normal goods)"   | Substitution effect is always **non-positive** (never increases demand when own price rises) |
| "Income and substitution effects are always the same sign" | Normal goods: same direction. Inferior goods: opposite → can cancel or reverse               |
| "size + power = 1" (confused with ECON3334)                | Unrelated — in micro, income effect + substitution effect = total effect                     |

## Related Notes

- [[01_preferences_utility]] — IC shape determines substitution effect magnitude
- [[02_budget_constraint_optimization]] — budget line shifts drive both effects
- [[03_elasticity]] — Giffen goods have upward-sloping demand
- [[04_corner_solutions]] — perfect substitutes always lead to corner solutions
- [[../ECON3334/04_hypothesis_testing]] — unrelated, but "size + power" confusion is a known exam trap

---
*Sources: 7fa33bb5 (perfect complements sub effect = 0, Hicksian vs Slutsky, perfect substitutes)*
