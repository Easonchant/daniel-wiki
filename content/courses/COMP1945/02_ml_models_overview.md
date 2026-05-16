# Machine Learning Models Overview

## Definition

**Machine Learning**: systems that learn patterns from data to make predictions or decisions without explicit programming.

## Two Main Problem Types

| Type | Output | Examples |
|---|---|---|
| **Regression** | Continuous number | Exam score, wind speed, house price |
| **Classification** | Discrete category | Pass/fail, spam/not-spam, signal level |

## Learning Paradigms

| Paradigm | Training data | Examples |
|---|---|---|
| **Supervised** | Labeled (X with known Y) | Regression, classification |
| **Unsupervised** | Unlabeled (X only) | Clustering, dimensionality reduction |
| **Reinforcement** | Rewards/penalties | Game AI, robotics |

## Generative vs Discriminative Models

| | Generative | Discriminative |
|---|---|---|
| **Learns** | P(X, Y) — joint distribution | P(Y\|X) — conditional |
| **Can generate** | New data samples | Predictions only |
| **Examples** | Naive Bayes, VAE, GAN | Logistic regression, SVM, Random Forest |
| **Strength** | Works with less data; can generate samples | Usually more accurate for classification |

## Common Models

### Linear Regression
- Predicts continuous Y from linear combination of features
- Y = β₀ + β₁X₁ + β₂X₂ + ...
- Interpretable; assumes linearity
- See also: [[../ECON3334/05_ols_simple_regression]]

### Logistic Regression
- Binary classification; outputs probability via sigmoid
- P(Y=1) = 1 / (1 + e^(−z)), where z = Xβ
- Discriminative despite "regression" in name

### K-Nearest Neighbors (KNN)
- Classify new point by majority vote of K nearest neighbors
- No training phase; slow at prediction
- K is a hyperparameter (larger K = smoother decision boundary)

### Decision Tree
- Splits data on feature thresholds recursively
- Interpretable; tends to overfit with deep trees

### Random Forest
- Ensemble of many decision trees, each trained on bootstrap sample with random feature subset
- Reduces overfitting via averaging — see [[03_random_forest_ensemble]]

### Support Vector Machine (SVM)
- Finds the hyperplane with maximum margin between classes
- Kernel trick extends to non-linear boundaries

### Naive Bayes
- Generative; applies Bayes' theorem with feature independence assumption
- Fast; works well for text classification

### Neural Networks / Deep Learning
- Layers of interconnected nodes (perceptrons)
- Universal approximator; needs lots of data
- Base unit: **Perceptron** — weighted sum of inputs → activation function → output

## Perceptron vs Regression

| | Perceptron | Linear Regression |
|---|---|---|
| Output | Binary (0 or 1) after threshold | Continuous |
| Learning | Update weights on misclassification | Minimize SSR (least squares) |
| Use | Classification | Regression |

## Model Selection Heuristics

| Situation | Suggested Model |
|---|---|
| Small data, need interpretability | Logistic Regression, Decision Tree |
| Tabular data, high accuracy needed | Random Forest, Gradient Boosting |
| Text / sequential data | NLP models, RNN, Transformers |
| Need to generate new samples | GAN, VAE |
| Labeled data scarce | Naive Bayes |

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| "Logistic regression is generative" | Logistic regression is discriminative — it models P(Y\|X) directly |
| "More complex model = better" | Overfitting: complex models may memorize noise, fail on new data |
| Ignoring the problem type | Always identify regression vs classification before choosing a model |

## Related Notes

[[01_eda_data_exploration]] — EDA informs model choice
[[03_random_forest_ensemble]] — deep dive on Random Forest
[[04_model_evaluation_metrics]] — how to measure model quality
