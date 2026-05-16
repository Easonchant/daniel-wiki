# Model Evaluation Metrics

## Definition

Metrics quantify how well a model's predictions match reality. Choose the right metric based on the problem type (regression vs classification).

## Regression Metrics

### R² (Coefficient of Determination)
$$R^2 = 1 - \frac{SSR}{TSS} = 1 - \frac{\sum(y_i - \hat{y}_i)^2}{\sum(y_i - \bar{y})^2}$$

- Range: (−∞, 1]; perfect model = 1; baseline (always predict mean) = 0; can be negative
- Interpretation: R² = 0.84 means the model explains **84% of the variance** in the target
- **Same formula as in econometrics** — see [[../ECON3334/05_ols_simple_regression]]

**Trap:** Optimizing R² to 1 on training data = overfitting (model memorized data). Always check test R².

### MAE (Mean Absolute Error)
$$MAE = \frac{1}{n}\sum|y_i - \hat{y}_i|$$

- In original units of the target (e.g., km/h for wind speed)
- Less sensitive to outliers than RMSE
- Typhoon project result: MAE ≈ 8.0 km/h

### RMSE (Root Mean Squared Error)
$$RMSE = \sqrt{\frac{1}{n}\sum(y_i - \hat{y}_i)^2}$$

- In original units; penalizes large errors more than MAE
- More common as optimization target (least squares)

| Metric | Penalizes large errors | Interpretable units | Use when |
|---|---|---|---|
| R² | Relative | No (ratio) | Comparing models |
| MAE | Equally | Yes | Outliers exist; need absolute magnitude |
| RMSE | More (squared) | Yes | Large errors are especially costly |

## Classification Metrics

### Accuracy
$$\text{Accuracy} = \frac{\text{Correct Predictions}}{\text{Total Predictions}}$$

**Weakness:** Misleading on imbalanced datasets. If 95% of emails are ham, predicting "ham" always gives 95% accuracy but zero spam detection.

### Confusion Matrix

|  | Predicted Positive | Predicted Negative |
|---|---|---|
| **Actual Positive** | TP (True Positive) | FN (False Negative) |
| **Actual Negative** | FP (False Positive) | TN (True Negative) |

### Precision, Recall, F1

$$\text{Precision} = \frac{TP}{TP + FP}$$ — "Of predicted positives, how many are correct?"

$$\text{Recall} = \frac{TP}{TP + FN}$$ — "Of actual positives, how many did we catch?"

$$F1 = \frac{2 \times \text{Precision} \times \text{Recall}}{\text{Precision} + \text{Recall}}$$ — harmonic mean

| High priority | Use |
|---|---|
| Minimize false positives (spam filter) | High Precision |
| Minimize false negatives (disease detection) | High Recall |
| Balance both | F1 score |

## Cross-Validation

- **K-Fold CV**: split data into K folds; train on K−1, test on 1; rotate; average scores
- More reliable than single train/test split for small datasets
- CV R² is reported in COMP1945 assignment results

## Model Comparison Pattern (COMP1945 Assignment)

| Model | CV R² |
|---|---|
| RF (wrong features) | 0.11 |
| RF (correct features) | ~0.86 |
| Stacking Ensemble (RF + GB + HGB) | ~0.92+ |

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| Reporting train R² = 1.0 as success | Overfitting — always report test/CV score |
| "R² closer to 1 = always better" | Overfitting: high train R², low test R² is failure |
| Using accuracy for imbalanced classification | Use F1 score or AUC-ROC |
| Choosing model only by R² | Also consider interpretability, training time, and prediction speed |

## Related Notes

[[03_random_forest_ensemble]] — how RF achieves high R²
[[02_ml_models_overview]] — which metric to use for which model type
[[../ECON3334/05_ols_simple_regression]] — R² same concept in econometrics context
