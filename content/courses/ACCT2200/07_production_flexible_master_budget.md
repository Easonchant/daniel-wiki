# Production Budget & Master Budget Framework

## Definition

A **Master Budget** is the comprehensive financial plan for a period, starting from the sales budget and cascading through all operating and financial budgets. It is based on **planned production volume**.

## Budget Hierarchy (Cascade)

```
Sales Budget
    ↓
Production Budget          ← needs ending inventory target + beginning inventory
    ↓
Direct Materials Budget    ← DM needed for production + DM ending inventory
    ↓
Direct Labor Budget        ← DL hours × DL rate
    ↓
Manufacturing Overhead Budget (Variable + Fixed)
    ↓
SG&A Budget
    ↓
Budgeted Income Statement → Cash Budget → Budgeted Balance Sheet
```

Each budget feeds into the next — errors propagate downward.

## Production Budget Formula

$$\text{Required Production} = \text{Budgeted Sales} + \text{Desired Ending Inventory} - \text{Beginning Inventory}$$

**Example:**
- Budgeted sales: 10,900 units
- Desired ending inventory: 1,500 units
- Beginning inventory: 1,600 units
- Required production = 10,900 + 1,500 − 1,600 = **10,800 units**

## Direct Materials Budget

$$\text{DM to Purchase} = (\text{DM needed for production}) + \text{Desired Ending DM} - \text{Beginning DM}$$

## Overhead Budget (Variable)

$$\text{Budgeted Variable OH} = \text{Fixed OH} + (\text{Variable OH rate} \times \text{Production})$$

**Example:**
- Budgeted August production: 6,000 + (40% × 7,500) − (40% × 6,000) = 6,600 units
- OH = $17,000 + $6 × 6,600 = **$56,600**

## Flexible Budget vs Master Budget

| | Master Budget | Flexible Budget |
|---|---|---|
| Based on | Planned (budgeted) volume | **Actual** volume |
| Purpose | Goal-setting | Performance evaluation |
| Variable costs | Plan price × plan qty | Standard price × actual qty |

**Key rule:** Never compare actual costs directly to master budget when actual volume ≠ planned volume. Always restate to flexible budget first.

$$\text{Volume Variance} = \text{Flexible Budget} - \text{Master Budget}$$
$$\text{Spending Variance} = \text{Actual} - \text{Flexible Budget}$$

## Behavioral Issues in Budgeting

- **Budget slack (padding)**: Managers overstate expenses or understate revenue to make targets easy to hit
- **Short-termism**: Focus on hitting this year's budget at the expense of long-term value
- **Gaming**: Over-produce to boost absorption income (see [[06_absorption_vs_variable_costing]])

**Participative budgeting** (bottom-up) increases motivation but creates more slack risk.

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| Forgetting +/− inventory adjustment in production budget | Production ≠ Sales unless inventory is constant |
| Using master budget to evaluate manager when volume changed | Must use flexible budget — otherwise volume variance distorts performance |
| "Flexible budget is done before the period" | Flexible budget is prepared AFTER, using actual volume |
| DM budget: forgetting ending DM inventory | Same logic as production budget — need to buy for production AND to replenish inventory |

## Related Notes

[[02_standard_costing_variance_analysis]] — flexible budget is the benchmark for variance analysis
[[05_cvp_breakeven_dol]] — fixed vs variable cost distinction is foundational here
