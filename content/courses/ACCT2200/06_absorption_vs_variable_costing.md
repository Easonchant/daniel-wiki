# Absorption vs Variable Costing

## Definition

Two ways to assign manufacturing costs to products, differing only in how **Fixed Manufacturing Overhead (Fixed MOH)** is treated.

| | Variable Costing | Absorption Costing |
|---|---|---|
| DM | Product cost | Product cost |
| DL | Product cost | Product cost |
| Variable MOH | Product cost | Product cost |
| **Fixed MOH** | **Period cost** (expense now) | **Product cost** (expense when sold) |
| Variable SG&A | Period cost | Period cost |
| Fixed SG&A | Period cost | Period cost |

- **Absorption** = all manufacturing costs "absorbed" into the product (required for external reporting under GAAP/IFRS)
- **Variable** = only variable costs in product; fixed MOH expensed immediately (better for internal decisions)

## Income Difference: When Production ≠ Sales

$$\text{Absorption Income} - \text{Variable Income} = \text{Fixed MOH per unit} \times (\text{Units Produced} - \text{Units Sold})$$

| Scenario | Which is higher? |
|---|---|
| Production > Sales (inventory builds up) | Absorption income **higher** (some fixed MOH deferred in inventory) |
| Production < Sales (drawing down inventory) | Variable income **higher** (old fixed MOH released from inventory hits COGS) |
| Production = Sales | **Same** income |

**Intuition:** Under absorption, if you produce more than you sell, some fixed overhead gets "stored" in ending inventory on the balance sheet rather than expensed — this inflates income. Variable costing always expenses all fixed MOH in the current period regardless of inventory.

## Income Statement Formats

**Variable Costing (Contribution Format):**
```
Sales                                    $XXX
− Variable COGS (DM+DL+Variable MOH)    (XXX)
─────────────────────────────────────────────
Manufacturing Contribution Margin        $XXX
− Variable SG&A                         (XXX)
─────────────────────────────────────────────
Contribution Margin                      $XXX
− Fixed MOH                             (XXX)
− Fixed SG&A                            (XXX)
─────────────────────────────────────────────
Operating Income                         $XXX
```

**Absorption Costing (Traditional Format):**
```
Sales                                    $XXX
− COGS (DM+DL+Variable MOH+Fixed MOH)   (XXX)
─────────────────────────────────────────────
Gross Profit                             $XXX
− SG&A (variable + fixed)               (XXX)
─────────────────────────────────────────────
Operating Income                         $XXX
```

## Fixed MOH Per Unit (Absorption)

$$\text{Fixed MOH rate} = \frac{\text{Total Fixed MOH}}{\text{Budgeted Production Units}}$$

Under-/Over-applied if actual production ≠ budgeted.

## Example

Fixed MOH = $100,000; Produced = 10,000 units; Sold = 8,000 units

- Fixed MOH per unit = $10
- Units in ending inventory = 2,000

**Absorption income** − **Variable income** = $10 × (10,000 − 8,000) = **$20,000 higher under absorption**
(2,000 units × $10 fixed MOH stays in inventory, not expensed)

## Why Variable Costing is Better for Decisions

Absorption income can be manipulated by over-producing (increases income even if nothing extra is sold). Variable costing ties income directly to sales — no gaming through inventory build-up.

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| Thinking SG&A treatment differs | BOTH methods expense all SG&A as period costs |
| "Variable costing is GAAP" | Variable costing is for internal use only; GAAP requires absorption |
| Higher inventory = higher variable income | Wrong: higher inventory = higher ABSORPTION income; variable income doesn't depend on production |
| Fixed MOH rate uses actual production | Rate uses **budgeted** production to set predetermined rate |

## Related Notes

[[05_cvp_breakeven_dol]] — variable costing aligns with contribution margin format
[[02_standard_costing_variance_analysis]] — standard cost system uses predetermined rates
