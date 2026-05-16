# Corner Solutions and Quasi-Linear Utility

## Definition

**Interior solution**: optimum is at a point where x > 0 and y > 0; IC is tangent to budget line.

**Corner solution**: optimum is at a boundary — either x = 0 or y = 0; IC is not tangent to budget line (instead, MRS ≠ price ratio at the corner).

## When Do Corner Solutions Arise?

At an interior solution, $MRS = P_x/P_y$. If this requires a *negative* quantity of some good, then the true optimum is forced to the boundary.

**Decision rule at a corner** (e.g., x = 0):
- If $MRS|_{x=0} < P_x/P_y$: x's marginal value is less than its price → set x = 0 ✓
- If $MRS|_{x=0} > P_x/P_y$: x is "worth it" → not a corner, must have interior

## Quasi-Linear Utility: The Classic Corner-Solution Trap

Quasi-linear utility: $U(x, y) = f(x) + y$ (linear in y; curved in x).

Step 1 — Set up interior optimum: $MU_x/MU_y = P_x/P_y$  
Step 2 — Solve for x (interior x is independent of income m!)  
Step 3 — Check if y ≥ 0: substitute back into budget constraint  
Step 4 — If y < 0, you have a **corner solution**: set y = 0, spend all income on x

### Example: $U(x, y) = \frac{1}{8}x + \ln y$, $P_x = 3, P_y = 4, m = 20$

**Step 1** — Interior: $\frac{MU_x}{MU_y} = \frac{P_x}{P_y}$

$$\frac{1/8}{1/y} = \frac{3}{4} \implies \frac{y}{8} = \frac{3}{4} \implies y = 6$$

**Step 2** — Check budget: $3x + 4(6) = 20 \implies x = -\frac{4}{3} < 0$ ❌

x is negative → interior solution infeasible → **corner solution: x = 0**

**Step 3** — Corner: $4y = 20 \implies y = 5$

Optimum: **(x, y) = (0, 5)**

**Why the MRS rule still works at the corner:**  
At (0, 5): $MRS = \frac{1/8}{1/5} = \frac{5}{8} < \frac{3}{4} = \frac{P_x}{P_y}$  
x is relatively expensive → don't buy x → x = 0 confirmed ✓

## Graphical Interpretation

At a corner solution:
- IC crosses the budget line rather than being tangent to it
- The IC at the corner has a **flatter** slope than the budget line (MRS < P_x/P_y)
- Any move along the budget line toward buying x would land on a lower IC

## Another Classic: $U(s, t) = s + \ln t$ (Stamps and Twinkies)

Interior: $MRS = t = p_s/p_t$ → interior demand: $t^* = p_s/p_t$

Spend remaining income on stamps: $s^* = (m - p_s)/p_s$ → requires $m \geq p_s$

Corner condition: if $m < p_s$, then $s^* = 0$, $t^* = m/p_t$

$$t^* = \begin{cases} p_s/p_t & \text{if } m \geq p_s \\ m/p_t & \text{if } m < p_s \end{cases}$$

## Common Traps / Exam Tips

| Mistake                                                        | Correction                                                                                         |
| -------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- |
| "Interior optimum exists if MRS = price ratio has a solution"  | Must also check that resulting quantities are **non-negative**                                     |
| "Cannot afford 6 units of y"                                   | More precise: interior optimum requires negative x, which is infeasible → forced to corner         |
| "Quasi-linear demand for x depends on income"                  | Interior demand for x in quasi-linear utility is **independent of income** (income only affects y) |
| "The word 'always' in exam questions means the answer is True" | "Always" is often a trap — find the exception (e.g., corner case)                                  |

## Related Notes

- [[01_preferences_utility]] — IC curvature and tangency
- [[02_budget_constraint_optimization]] — MRS = price ratio is the interior condition
- [[05_income_substitution_effects]] — quasi-linear utility has zero income effect for the curved good

---
*Sources: 7fa33bb5 (corner solution with quasi-linear utility), 1f3dfd8e (stamps/twinkies quasi-linear), 9d591144 (same)*
