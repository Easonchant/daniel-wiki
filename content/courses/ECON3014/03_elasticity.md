# Price Elasticity of Demand

## Definition

**Price elasticity of demand**: percentage change in quantity demanded per 1% change in price.

$$E_d = \frac{P}{Q} \cdot \frac{\partial Q}{\partial P}$$

## Intuition

Measures how **sensitive** demand is to price changes. A large |E_d| = elastic demand (consumers respond a lot); small |E_d| = inelastic (not very responsive).

## Sign: Always Negative (for Normal Goods)

By the **Law of Demand**, ∂Q/∂P < 0. Since P > 0 and Q > 0, the entire expression is negative.

**Exception: Giffen goods** — a special class of inferior good where the income effect dominates the substitution effect. Demand slopes upward, making E_d positive. Extremely rare.

**Notation convention**: some textbooks define E_d = −(P/Q)·(∂Q/∂P) to report a positive number. Check which convention your course uses.

## Linear Demand: Elasticity Varies Along the Curve

For $Q = a - bP$ (where a, b > 0):
$$E_d = \frac{P}{Q} \cdot (-b) = \frac{-bP}{a - bP}$$

Three key properties:

| Point on Curve | Elasticity | Why |
|---|---|---|
| $P = 0$ | $E_d = 0$ | Numerator = 0 |
| Middle of curve | $E_d = -1$ (unit elastic) | Midpoint of demand |
| $Q = 0$ (top) | $E_d \to -\infty$ | Denominator → 0 |

**Key insight**: elasticity = (P/Q) × slope. The slope (−b) is constant on a linear curve, but P/Q changes — small at low prices (high Q) and large at high prices (low Q). So demand becomes **more elastic as price rises**.

## Classification

| \|E_d\| | Name | Interpretation |
|---|---|---|
| \|E_d\| > 1 | Elastic | % change in Q > % change in P |
| \|E_d\| = 1 | Unit elastic | % change in Q = % change in P |
| \|E_d\| < 1 | Inelastic | % change in Q < % change in P |
| \|E_d\| = 0 | Perfectly inelastic | Q doesn't respond to P |
| \|E_d\| → ∞ | Perfectly elastic | Q changes infinitely for tiny P change |

## Formula Summary

$$E_d = \frac{P}{Q} \cdot \frac{dQ}{dP} \qquad \text{(point elasticity)}$$

For linear demand $Q = a - bP$:
$$E_d = \frac{-bP}{a - bP}$$

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "Elasticity is the same as the slope" | Slope = dQ/dP (constant on linear curve); elasticity = (P/Q)·slope (varies along curve) |
| "Steep demand curve = inelastic everywhere" | Inelastic **at a given price point**, not everywhere |
| "Price elasticity is always negative" | Giffen goods and Veblen goods are exceptions (positive) |
| "On a linear demand curve, E_d is constant" | No — it changes from 0 at P=0 to −∞ at Q=0 |

## Related Notes

- [[01_preferences_utility]] — demand curves derived from utility maximization
- [[07_monopoly]] — monopoly pricing depends on elasticity (Lerner index: (P-MC)/P = 1/\|E_d\|)
- [[05_income_substitution_effects]] — Giffen goods arise from dominant income effect

---
*Sources: aecc096a (price elasticity always negative, Giffen goods exception, linear demand properties)*
