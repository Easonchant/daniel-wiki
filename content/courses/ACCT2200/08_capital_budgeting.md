# Capital Budgeting

## Definition

Capital budgeting evaluates **long-term investment decisions** — whether to acquire equipment, launch a project, or expand capacity. Methods compare the expected returns of a project against its cost.

## Four Main Methods

| Method | Basis | Time Value? | Decision Rule |
|---|---|---|---|
| **Payback Period** | How long to recover initial investment | ❌ No | Accept if payback ≤ cutoff |
| **ARR** (Accounting Rate of Return) | Average accounting profit / investment | ❌ No | Accept if ARR ≥ hurdle rate |
| **NPV** | Present value of cash flows − initial cost | ✅ Yes | Accept if NPV ≥ 0 |
| **IRR** | Discount rate that makes NPV = 0 | ✅ Yes | Accept if IRR ≥ cost of capital |

## ARR (Accounting Rate of Return)

$$ARR = \frac{\text{Average Annual Net Operating Income}}{\text{Initial Investment}}$$

ARR uses **accounting income** (after depreciation), NOT cash flows.

### Example

Initial investment: \$1,000,000. Annual net operating income: \$108,000.

$$ARR = \frac{108{,}000}{1{,}000{,}000} = 10.8\%$$

Compare to hurdle rate: if hurdle rate = 8% → **accept** (10.8% > 8%).

### Why ARR is Criticized

1. **Ignores time value of money** — \$1 received 10 years from now is treated the same as \$1 today
2. **Uses accounting income, not cash flows** — susceptible to accrual accounting choices (depreciation method, etc.)
3. **No standard definition** — some use initial investment, others use average investment in the denominator

## NPV (Net Present Value)

$$NPV = \sum_{t=1}^{n} \frac{CF_t}{(1+r)^t} - \text{Initial Investment}$$

**Decision rule**: NPV ≥ 0 → accept. NPV is the gold standard because it:
- Accounts for the time value of money
- Uses actual cash flows
- Directly measures value created

### Conflict with ROI / ARR

A project can have **positive NPV but lower ARR/ROI** than the division's current average. A manager evaluated on ROI may reject positive-NPV projects → **goal incongruence**. This is why residual income (RI > 0 ↔ NPV > 0) better aligns manager incentives. → see [[04_balanced_scorecard_roi]]

## Payback Period

$$\text{Payback} = \frac{\text{Initial Investment}}{\text{Annual Cash Flow}} \quad \text{(for uniform flows)}$$

Simple but flawed: ignores cash flows **after** the payback date entirely. A project with a long payback but massive terminal cash flow could be rejected wrongly.

**Use case**: useful as a secondary measure for liquidity risk (how quickly do we get our money back?), not as a primary investment criterion.

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "ARR uses cash flows" | ARR uses **accounting net operating income** (after depreciation), not cash flows |
| "High ARR = positive NPV" | Not necessarily — ARR ignores time value; a project can have high ARR but negative NPV |
| "Shorter payback = better investment" | Ignores returns after payback date — a project with huge late cash flows could lose to a mediocre one |
| "ARR > hurdle rate means always accept" | ARR is a rough screen; final decision should use NPV or IRR |
| "NPV and IRR always agree" | They agree on accept/reject but may rank mutually exclusive projects differently |

## Related Notes

- [[04_balanced_scorecard_roi]] — ROI conflict with positive-NPV projects; RI solves it
- [[01_relevant_costs_differential_analysis]] — relevant costs matter for cash flow estimation in NPV

---
*Sources: 4f32c6db (ARR concept explanation, capital budgeting context)*
