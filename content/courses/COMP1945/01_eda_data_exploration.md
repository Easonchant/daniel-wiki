# Exploratory Data Analysis (EDA)

## Definition

EDA is the process of understanding a dataset *before* modeling — finding patterns, distributions, outliers, and relationships through summary statistics and visualizations.

## Data Types

| Type | Examples | Suitable Visualization |
|---|---|---|
| Numeric (continuous) | score, age, income | Histogram, boxplot, density plot |
| Numeric (discrete) | count, rank | Bar chart, histogram |
| Categorical (nominal) | major, gender | Bar chart, grouped boxplot |
| Categorical (ordinal) | year of study, rating | Bar chart |

**Trap:** `id` column is technically numeric but has no analytical meaning — exclude from analysis.

## Key Descriptive Statistics

| Statistic | Meaning | Robust to outliers? |
|---|---|---|
| Mean | Average | No |
| Median | Middle value | Yes |
| Min / Max | Range bounds | — |
| IQR (Q3−Q1) | Middle 50% spread | Yes |
| Standard Deviation | Average deviation from mean | No |

## Chart Types & When to Use

### Histogram
- Shows distribution of ONE numeric variable
- X-axis = value bins, Y-axis = frequency/count
- Look for: shape (symmetric/skewed), peaks (unimodal/bimodal), spread

### Boxplot
- Shows 5-number summary: min, Q1, median, Q3, max
- Useful for comparing distribution across groups (e.g., attendance level vs exam score)
- Outliers shown as individual dots beyond 1.5×IQR

### Density Plot
- Smoothed version of histogram
- Better for comparing distributions of multiple groups on same axis
- Reveals bimodal distributions and overlap that boxplots hide

### Scatter Plot
- Shows relationship between TWO numeric variables
- Look for: direction (positive/negative), strength (tight/scattered), form (linear/curved)
- X = predictor variable, Y = outcome variable

## Reading Patterns

**Bimodal distribution**: two peaks → two distinct sub-populations exist
**Right skew**: long tail to the right → median < mean; a few large values
**Left skew**: long tail to the left → median > mean

**Example (from COMP1945 assignment):**
- Year 4 students: highest peak (concentrated around high scores)
- Year 1 students: bimodal (two modes — some high, some low)
- Year 3 students: widest spread (most variation)

## Density Plot vs Boxplot Tradeoff

| | Boxplot | Density Plot |
|---|---|---|
| Shows exact quartiles | Yes | No |
| Shows bimodal distribution | No | Yes |
| Shows distributional overlap | No | Yes |
| Easy to compare medians | Yes | No |

**Exam answer:** Density plots reveal distributional overlap and bimodal structures that boxplots hide.

## Common Traps / Exam Tips

| Mistake | Correction |
|---|---|
| Reporting mean for skewed data | Use median for skewed distributions (robust to outliers) |
| Assuming one chart tells the full story | Use multiple chart types — histogram + boxplot complement each other |
| Ignoring missing values | Always check: how many NaN/null values exist before proceeding |
| Using scatter plot for categorical X | Use grouped boxplot or bar chart instead |

## Related Notes

[[02_ml_models_overview]] — after EDA, choose model based on data type and problem type
[[04_model_evaluation_metrics]] — evaluation metrics depend on what EDA reveals about target distribution
[[../ECON3334/05_ols_simple_regression]] — scatter plot interpretation connects to regression
