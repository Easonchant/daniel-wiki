# Random Forest & Ensemble Methods

## Definition

**Random Forest** = ensemble of many decision trees, each trained on:
1. A **bootstrap sample** (random sample with replacement from training data)
2. A **random subset of features** at each split

Final prediction = average (regression) or majority vote (classification) across all trees.

## Why Random Forest Works

Single decision trees overfit — they memorize the training data. RF reduces overfitting by:
- **Bagging** (bootstrap aggregating): averaging many trees reduces variance without increasing bias
- **Feature randomness**: decorrelates trees so their errors cancel out

## Key Hyperparameters (KNIME / scikit-learn)

| Parameter | Effect | Tuning direction for higher R² |
|---|---|---|
| **Number of trees** | More trees = more stable; diminishing returns | Increase (e.g., 100 → 1000) |
| **Max tree depth** | Deeper = more complex fit | Increase (e.g., 10 → 100) |
| **Min node size** | Min samples per leaf | Decrease (e.g., 10 → 1) |
| **Min child size** | Min samples to split a node | Decrease (e.g., 5 → 1) |
| **Max features** | Fraction of features per split | Tune (√n_features default) |

**Caution:** Pushing depth to max and node size to 1 causes overfitting — perfect R² on training but poor on test.

## Ensemble Methods Comparison

| Method | How trees are built | Speed | Tendency |
|---|---|---|---|
| **Random Forest** | Independent (parallel, bagging) | Fast | Reduces variance |
| **Gradient Boosting (GB)** | Sequential (each tree corrects previous errors) | Slower | Reduces bias + variance |
| **XGBoost / LightGBM** | Optimized GB implementations | Fastest | Best overall performance |
| **Stacking Ensemble** | Combine predictions of multiple models via meta-model | Slowest | Combines strengths of different models |

In the COMP1945 project test: Stacking (RF + GB + HistGB) achieved CV R² ≈ 0.9+ vs Random Forest alone ≈ 0.16 (because of wrong feature selection).

## Feature Importance

RF provides feature importance scores = how much each feature reduces impurity across all trees.

**COMP1945 lesson:** The six most important features (`past_gpa`, `M1`, `M2`, `M3`, `M4`, `sleep_hours`) were accidentally excluded via Column Filter node → R² collapsed to 0.11. Including them pushed R² to ~0.86.

**Rule:** Always verify which features are actually going into the model before tuning hyperparameters.

## KNIME Workflow Pattern

```
CSV Reader
    → Column Filter (include ALL relevant features)
    → Normalizer (optional, not required for RF)
    → Partitioning (80/20 or time-based split)
    → Random Forest Learner
    → Random Forest Predictor
    → Numeric Scorer (R², MAE, RMSE)
```

## Train/Test Split Best Practices

| Split method | Use case |
|---|---|
| Random 80/20 | Cross-sectional data (no time order) |
| Time-based (e.g., 2000–2018 train, 2019–2023 test) | Time-series data (typhoon project) |
| K-Fold Cross Validation | Small datasets; more robust estimate |

**Never use future data to train.** For typhoon prediction, using random split leaks future typhoon patterns into training data.

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "More trees always improves accuracy significantly" | After ~200 trees, gains are minimal |
| Tuning hyperparameters before fixing feature selection | Feature selection has MORE impact than hyperparameter tuning |
| Using train R² as the metric | Always report **test/validation R²**; train R² can be 1.0 even with terrible generalization |
| Random split for time-series | Use chronological split to avoid data leakage |

## Related Notes

[[02_ml_models_overview]] — RF in context of all models
[[04_model_evaluation_metrics]] — R², MAE, RMSE interpretation
[[../ECON3334/05_ols_simple_regression]] — cross: R² has the same interpretation in both regression and RF evaluation
