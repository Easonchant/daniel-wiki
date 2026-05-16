# CVP Analysis, Break-even & DOL

## Definition

**Cost-Volume-Profit (CVP) Analysis** examines how changes in volume, price, and costs affect profit. It separates costs into fixed and variable to model the relationship between activity and income.

## Key Terms & Formulas

**Contribution Margin (CM):**
$$CM = \text{Revenue} - \text{Variable Costs}$$
$$CM\text{ per unit} = \text{Price} - \text{Variable Cost per unit}$$
$$CM\text{ Ratio} = \frac{CM}{\text{Revenue}} = \frac{CM\text{ per unit}}{\text{Price}}$$

Intuition: CM is what's left to cover fixed costs after paying variable costs. Every unit sold contributes CM toward fixed costs, then profit.

**Operating Income:**
$$\text{Operating Income} = CM - \text{Fixed Costs} = (P - V) \times Q - FC$$

**Break-even Point:**
$$Q_{BE} = \frac{\text{Fixed Costs}}{CM\text{ per unit}}$$
$$\text{Sales}_{BE} = \frac{\text{Fixed Costs}}{CM\text{ Ratio}}$$

At break-even: Operating Income = 0.

**Target Profit:**
$$Q_{\text{target}} = \frac{\text{Fixed Costs} + \text{Target Profit}}{CM\text{ per unit}}$$

**Margin of Safety:**
$$\text{Margin of Safety} = \text{Actual Sales} - \text{Break-even Sales}$$
$$\text{MoS \%} = \frac{\text{Actual Sales} - \text{Break-even Sales}}{\text{Actual Sales}}$$

## Degree of Operating Leverage (DOL)

$$DOL = \frac{\text{Contribution Margin}}{\text{Operating Income}}$$

**Intuition:**
- High fixed costs → high CM (before covering FC) → high DOL
- DOL tells you: a 1% increase in sales → DOL% increase in operating income
- High DOL = **more risk** (big swings in profit when volume changes) + **more reward**

**Example:**
- CM = $500,000; Operating Income = $100,000
- DOL = 5
- If sales rise 10% → profit rises 5 × 10% = **50%**

**Trap:** DOL changes with volume — it's not a constant for a company.

## CVP Assumptions (Exam!)

1. Costs are perfectly linear (no economies of scale)
2. All production is sold (no inventory change)
3. Fixed costs stay fixed over the relevant range
4. If multiple products, sales mix is constant

## Income Statement (Contribution Format)

```
Sales Revenue                    $XXX
− Variable Costs                 (XXX)
─────────────────────────────────────
Contribution Margin              $XXX
− Fixed Costs                    (XXX)
─────────────────────────────────────
Operating Income                 $XXX
```

vs. Traditional (absorption) format:
```
Sales Revenue                    $XXX
− Cost of Goods Sold             (XXX)   ← mixed (fixed + variable)
─────────────────────────────────────
Gross Profit                     $XXX
− SG&A                           (XXX)   ← mixed
─────────────────────────────────────
Operating Income                 $XXX
```

Contribution format is better for internal decision-making.

## Example

Price = $50/unit; VC = $30/unit; FC = $200,000; Units sold = 15,000

- CM/unit = $20; CM Ratio = 40%
- Break-even = $200,000 / $20 = **10,000 units** or $500,000 revenue
- Operating Income = $20 × 15,000 − $200,000 = $100,000
- DOL = ($20 × 15,000) / $100,000 = 300,000 / 100,000 = **3**
- Margin of Safety = 15,000 − 10,000 = 5,000 units

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| Using Gross Profit as CM | CM = Revenue − Variable Costs only; Gross Profit includes fixed OH |
| Break-even with taxes: use net income formula | Q = (FC + Net Income/(1−t)) / CM per unit |
| "Higher DOL is always better" | Higher DOL = higher risk; bad when volume falls |
| DOL is constant regardless of volume | DOL changes as operating income changes with volume |

## Related Notes

[[06_absorption_vs_variable_costing]] — how fixed costs hit income under different systems
[[01_relevant_costs_differential_analysis]] — CM used in keep-or-drop: keep if CM > avoidable FC
[[04_balanced_scorecard_roi]] — operating income feeds into ROI calculation
