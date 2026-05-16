# Standard Costing & Variance Analysis

## Definition

A **Standard Cost System** pre-sets what costs *should be* for each unit. The difference between actual and standard = **Variance**. Management investigates large variances to find problems.

Three cost systems:

| System | DM & DL | Overhead |
|---|---|---|
| Actual | Actual | Actual |
| Normal | Actual | Predetermined rate |
| **Standard** | **Standard** | **Standard** |

## Standard Cost Card

The "blueprint" for one unit of product:

```
Direct Materials:    SQ per unit × SP per unit  = $XX
Direct Labor:        SH per unit × SR per unit  = $XX
Variable Overhead:   SH per unit × SVOR rate    = $XX
Fixed Overhead:      SH per unit × SFOR rate    = $XX
──────────────────────────────────────────────────────
Total Standard Cost per unit                    = $XX
```

- **SQ** = Standard Quantity, **SP** = Standard Price
- **SH** = Standard Hours (per unit), **SR** = Standard Rate
- **SQ\*** = SQ per unit × Actual output (the flexible budget quantity)

## Variance Decomposition (Spending)

```
Total Budget Variance
    ├── Volume Variance    ← Flexible Budget − Master Budget (due to ≠ production volume)
    └── Spending Variance  ← Actual − Flexible Budget
            ├── Price Variance    ← paid more/less per input unit
            └── Quantity Variance ← used more/less input per output unit
```

**Favorable (F)** = spent less than standard (good)
**Unfavorable (U)** = spent more than standard (bad)

## Six Core Variance Formulas

### Direct Materials
| Variance | Formula | Responsibility |
|---|---|---|
| **Price (MPV)** | AQ purchased × (SP − AP) | Purchasing |
| **Quantity (MQV)** | (SQ\* − AQ used) × SP | Production |

### Direct Labor
| Variance | Formula | Responsibility |
|---|---|---|
| **Rate (LRV)** | AH × (SR − AR) | HR / Payroll |
| **Efficiency (LEV)** | (SH\* − AH) × SR | Production supervisor |

### Variable Overhead
| Variance | Formula | Responsibility |
|---|---|---|
| **Spending (VOSV)** | AH × (SVOR − AR) | Department manager |
| **Efficiency (VOEV)** | (SH\* − AH) × SVOR | Same as labor efficiency driver |

### Fixed Overhead
| Variance | Formula | Responsibility |
|---|---|---|
| **Budget (FOBV)** | Budgeted FOH − Actual FOH | Capacity planning |
| **Volume (FOVV)** | Applied FOH − Budgeted FOH = (SH\* − Budgeted SH) × SFOR | Production volume decisions |

> Fixed overhead has NO efficiency variance (fixed costs don't flex with hours used).

## Flexible Budget vs Master Budget

| | Master Budget | Flexible Budget | Actual |
|---|---|---|---|
| Production | Budgeted units | **Actual units** | Actual units |
| Cost | Standard | Standard per actual unit | Actual |

- **Volume Variance** = Flexible Budget − Master Budget (purely due to production ≠ plan)
- **Spending Variance** = Actual − Flexible Budget (efficiency/price issues at actual volume)

## Favorable ≠ Always Good

A favorable Price Variance on materials (bought cheap) might cause an unfavorable Quantity Variance (low-quality material wastes more). Look at the NET variance and context.

## Example — Direct Materials

- Standard: 4 lb × $2/lb = $8 per unit
- Actual: produced 25,000 units; bought & used 110,000 lb at $1.90/lb

SQ\* = 4 × 25,000 = 100,000 lb

**MPV** = 110,000 × ($2.00 − $1.90) = **$11,000 F**
**MQV** = (100,000 − 110,000) × $2.00 = **$20,000 U**
Net = $9,000 U → used too much material despite good price

## Example — Labor Rate Variance

Formula: (AR − SR) × AH = **rate variance** (also called "price variance for labor")

*Trap: "spending variance" for labor is NOT standard terminology — it's the rate variance.*

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| Using AQ purchased vs AQ used for MQV | MQV uses AQ **used**; MPV uses AQ **purchased** (may differ if inventory exists) |
| Thinking F variance is always good | Cheap materials → waste → net unfavorable |
| FOH has efficiency variance | Fixed overhead has NO efficiency variance |
| "Volume variance" = production problem | Volume variance just reflects output ≠ plan; it's not a cost control issue |
| Confusing SR × AH vs SH\* × SR | SR × AH = what we paid at standard rate; SH\* × SR = what we should have paid for actual output |

## Related Notes

[[01_relevant_costs_differential_analysis]] — relevant cost decisions
[[07_production_flexible_master_budget]] — budget framework (master budget → flexible budget)
