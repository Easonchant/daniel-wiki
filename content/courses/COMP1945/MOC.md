# COMP1945 — AI and Data Analytics: Map of Content

## Notes Index

| Note | One-line Definition |
|---|---|
| [[01_eda_data_exploration]] | Understand data through summary statistics and visualizations before modeling |
| [[02_ml_models_overview]] | Taxonomy of ML models: supervised/unsupervised, regression/classification, generative/discriminative |
| [[03_random_forest_ensemble]] | Ensemble of decision trees using bagging + feature randomness; tune depth and node size |
| [[04_model_evaluation_metrics]] | R², MAE, RMSE for regression; accuracy, precision, recall, F1 for classification |
| [[05_word_embeddings_nlp]] | Dense word vectors from distributional semantics; cosine similarity; antonym trap |
| [[06_prompt_engineering_injection]] | Design prompts for LLMs; adversarial injection attacks that bypass system instructions |

---

## Key Formulas

### Model Evaluation
- R² = 1 − SSR/TSS (same as econometrics)
- MAE = mean(|y − ŷ|)
- RMSE = √(mean((y − ŷ)²))
- Precision = TP/(TP+FP); Recall = TP/(TP+FN); F1 = 2×P×R/(P+R)

### Vector Operations (NLP)
- Dot product: **u**·**v** = Σ uᵢvᵢ
- Norm: ‖**u**‖ = √(Σ uᵢ²)
- Cosine similarity: (**u**·**v**) / (‖**u**‖ × ‖**v**‖)

### CVP in Production Budget (cross-topic)
- RF hyperparameters: Increase trees + depth, decrease min node size → higher R² (watch overfitting)

---

## Common Exam Traps

| Trap | Fix |
|---|---|
| Report train R² = 1.0 as success | Overfitting — always report test/CV R² |
| High cosine similarity = same meaning | Antonyms have high similarity (same contexts) |
| "More complex model = always better" | Overfitting; prefer simpler model if R² difference is small |
| Using accuracy on imbalanced data | Use F1 or AUC-ROC |
| Ignoring feature selection before hyperparameter tuning | Wrong features → R² < 0.2 regardless of tuning |
| Density plot and boxplot say the same thing | Density reveals bimodal and overlap that boxplot hides |
| "System prompt is injection-proof" | Small models (Gemma 3 1B) are vulnerable to template boundary attacks |

---

## COMP1945 Project — Typhoon Wind Prediction (Team 30)

**Goal:** Predict maximum sustained wind speed (km/h) at Waglan Island during typhoon events
**Model:** Random Forest Regressor → MAE ≈ 8.0 km/h, R² ≈ 0.841 on test set
**Data:**
- IBTrACS (NOAA): typhoon features — distance, bearing, central pressure, wind speed, R34
- HKO Tropical Cyclone Annual Reports: Waglan Island measured wind speed (target)
**Key lesson:** Feature selection mattered more than model choice

---

## Concept Dependencies

```
EDA → choose model type (regression vs classification)
    → identify data quality issues (missing values, outliers)

Models Overview → Random Forest (deep dive)
              → Word Embeddings (NLP subset)
              → Prompt Engineering (LLM-specific)

Random Forest → Model Evaluation Metrics
Word Embeddings → Prompt Engineering (LLMs use embeddings)
```
