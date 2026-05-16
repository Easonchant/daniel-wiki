# Monopoly: Pricing and Profit Maximization

## Definition

A **monopolist** is the sole seller in a market. Unlike competitive firms, a monopolist faces a downward-sloping demand curve and is a **price-maker** — it chooses both quantity and price.

## Revenue and Marginal Revenue

$$R(q) = p(q) \cdot q \qquad \text{(price is a function of quantity)}$$

$$MR(q) = \frac{dR}{dq} = p(q) + \frac{dp}{dq} \cdot q$$

Two components when selling one more unit:

| Term | Name | Sign |
|---|---|---|
| $+p(q)$ | Quantity effect: earn $p$ on the new unit | Positive |
| $\frac{dp}{dq} \cdot q$ | Price effect: must cut price on **all** previous units | Negative (law of demand: dp/dq < 0) |

**Key result**: $MR < p$ for a monopolist. The MR curve lies **below** the demand curve.

Contrast: competitive firm has $dp/dq = 0$ (price taker) → $MR = p$.

## Profit Maximization: MR = MC

Step 1: Find Q* where $MR(q) = MC(q)$  
Step 2: Read price from demand (AR) curve at Q*: $P^* = AR(Q^*)$

Never read price from MC or MR — price comes from **demand (AR)**.

## Average Revenue = Demand Curve

$$AR = \frac{R(q)}{q} = p(q)$$

The demand curve IS the AR curve for a monopolist.

## No Supply Curve

A competitive firm has $p = MC(q)$ → one-to-one mapping from price to quantity → **supply curve exists**.

A monopolist uses $MR(q) = MC(q)$, where MR depends on the **demand curve's shape**. Different demand curves → different optimal Q even at the same MC → no unique $q = S(p)$ function.

**Counter-example**: Same MC curve, two different demand curves → monopolist produces different Q but may charge the same P. Or same Q, different P. No supply function $Q = S(P)$ exists.

$$\text{Competitive: } p \to Q \text{ (one-to-one)} \qquad \text{Monopoly: } (p(q), MC) \to Q \text{ (not a function of price alone)}$$

## Monopoly Deadweight Loss

Monopolist restricts output below the competitive level: $Q_m < Q_c$. At $Q_m$: $P > MC$ → allocative inefficiency → DWL.

## Formula Summary

$$MR = p + \frac{dp}{dq} \cdot q \qquad \Rightarrow \qquad MR < p$$

$$\text{Lerner Index: } \frac{P - MC}{P} = \frac{1}{|E_d|}$$

At profit max: $P - MC = \frac{P}{|E_d|}$ (markup = inverse of price elasticity).

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "Monopolist's supply curve is the MC curve" | There is **no supply curve** for a monopolist |
| "Price is read from the MR curve" | Price is read from the **demand (AR) curve** at the optimal Q |
| "MR = p for all firms" | Only for competitive firms (price takers). Monopolist: MR < p |
| "Monopolist maximizes revenue" | Maximizes **profit** (TR − TC), not revenue |
| "Monopoly always makes a profit" | If price < ATC, monopolist makes a loss (may shut down) |

## Related Notes

- [[06_production_theory]] — MC curve comes from production cost structure
- [[03_elasticity]] — Lerner Index ties markup to price elasticity
- [[08_price_ceiling_monopoly]] — regulation effects on monopoly
- [[../ECON3334/05_ols_simple_regression]] — MR = p + q(dp/dq) uses product rule (same as OLS algebra)

---
*Sources: 87ce90f6 (MR formula derivation, quantity/price effect, no supply curve explanation)*
