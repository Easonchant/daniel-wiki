# Courses — Concept Index

*All university course concepts. Updated on every ingest.*

---

## ECON3334 — Econometrics

| 概念 | 一句話 | 筆記 |
|---|---|---|
| Statistical Inference | 用 sample 推斷 population；LLN + CLT + SE 三支柱 | [[courses/ECON3334/01_statistical_inference]] |
| LLN (Law of Large Numbers) | 樣本平均隨 n 增大收斂到母體平均 | [[courses/ECON3334/01_statistical_inference]] |
| CLT (Central Limit Theorem) | 無論母體分佈，樣本平均的分佈在大 n 下近似 Normal | [[courses/ECON3334/01_statistical_inference]] |
| Standard Error (SE) | 估計量在不同樣本間的標準差；SE = σ/√n | [[courses/ECON3334/01_statistical_inference]] |
| Unbiasedness / Consistency | Unbiased: E(θ̂)=θ；Consistent: θ̂→θ as n→∞ | [[courses/ECON3334/01_statistical_inference]] |
| Variance Rules | Var(cX)=c²Var(X)；Var sum rule 含 Cov 交叉項 | [[courses/ECON3334/02_variance_rules]] |
| Covariance / Correlation | Cov 的線性性質；\|corr\| ≤ 1 的證明 | [[courses/ECON3334/02_variance_rules]] |
| Chi-square Distribution | k 個獨立標準常態的平方和；E=k，Var=2k，右偏 | [[courses/ECON3334/03_distributions]] |
| t Distribution | Z 除以 √(χ²/k)；用於迴歸係數的假設檢定 | [[courses/ECON3334/03_distributions]] |
| F Distribution | 兩個 χ²/df 之比；用於 joint hypothesis test | [[courses/ECON3334/03_distributions]] |
| Bernoulli / Normal / Uniform | 四大基礎分佈的 E、Var、支撐 | [[courses/ECON3334/03_distributions]] |
| Hypothesis Testing | 假設 H₀ 為真，以 p-value 或 t-stat 判斷是否拒絕 | [[courses/ECON3334/04_hypothesis_testing]] |
| Type I / Type II Error | Type I = 冤枉好人 (α)；Type II = 放走壞人 (β) | [[courses/ECON3334/04_hypothesis_testing]] |
| Size and Power | Size = P(Type I)；Power = 1−β；兩者不互補 | [[courses/ECON3334/04_hypothesis_testing]] |
| Confidence Interval | β̂ ± 1.96·SE；與 t-test 等價 | [[courses/ECON3334/04_hypothesis_testing]] |
| OLS Simple Regression | 最小化 SSR 估計 E(Y\|X)=β₀+β₁X | [[courses/ECON3334/05_ols_simple_regression]] |
| β̂₀ and β̂₁ | β̂₁ = Cov(X,Y)/Var(X)；β̂₀ = Ȳ − β̂₁X̄ | [[courses/ECON3334/05_ols_simple_regression]] |
| TSS / ESS / SSR | TSS=ESS+SSR；R²=ESS/TSS | [[courses/ECON3334/05_ols_simple_regression]] |
| R² | 模型解釋 Y 變異的比例；= corr(X,Y)² | [[courses/ECON3334/05_ols_simple_regression]] |
| SER vs SD | SER = 殘差離散度；SD = Y 本身離散度；SER ≤ SD | [[courses/ECON3334/05_ols_simple_regression]] |
| OLS Algebraic Properties | Σûᵢ=0；Σûᵢ Xᵢ=0；迴歸線過(X̄,Ȳ) | [[courses/ECON3334/06_ols_properties]] |
| LSA (Least Squares Assumptions) | LSA1: E(u\|X)=0；LSA2: iid；LSA3: finite moments | [[courses/ECON3334/06_ols_properties]] |
| E(u\|X)=0 implies E(u·h(X))=0 | u 與任意 X 的函數都不相關（比 E(uX)=0 更強） | [[courses/ECON3334/06_ols_properties]] |
| Heteroskedasticity | Var(u\|X) 不是常數；破壞 SE，不破壞 β̂ unbiasedness | [[courses/ECON3334/07_heteroskedasticity]] |
| Robust SE (White SE) | 不假設 homoskedasticity 的 SE；modern default | [[courses/ECON3334/07_heteroskedasticity]] |
| Breusch-Pagan / White Test | 用 LM = n·R² ~ χ²(q) 檢定 heteroskedasticity | [[courses/ECON3334/07_heteroskedasticity]] |
| Causal Inference | 識別 X→Y 的因果效果；需要 ceteris paribus | [[courses/ECON3334/08_causal_inference]] |
| RCT (Randomized Controlled Trial) | 隨機分配 X 確保 E(u\|X)=0；因果識別的黃金標準 | [[courses/ECON3334/08_causal_inference]] |
| OVB (Omitted Variable Bias) | 省略同時影響 Y 且與 X 相關的變數；bias = β₂·δ̃₁ | [[courses/ECON3334/08_causal_inference]] |
| Selection on Observables | 加入 observable controls W 來消除 OVB | [[courses/ECON3334/08_causal_inference]] |
| Multiple Regression | k 個 regressors；β̂ᵢ 是 partial effect | [[courses/ECON3334/09_multiple_regression]] |
| Adjusted R² | R² 懲罰多加變數的版本；可以是負數 | [[courses/ECON3334/09_multiple_regression]] |
| Multicollinearity | Regressors 高度相關；脹 SE，不偏 β̂ | [[courses/ECON3334/09_multiple_regression]] |
| Frisch-Waugh Theorem | β̂₁ 等於 Y 對「X₁ 去除其他 regressors 後的殘差」做迴歸的斜率 | [[courses/ECON3334/09_multiple_regression]] |
| F-test (Joint Hypothesis) | 同時檢定多個係數為零；避免多個 t-test 的 Type I 膨脹 | [[courses/ECON3334/09_multiple_regression]] |
| Non-linear Regression | 邊際效應隨 X 變化；必須用 before-and-after；polynomial/log/interaction 三種工具 | [[courses/ECON3334/10_nonlinear_regression]] |
| Polynomial Regression | Y = β₀+β₁X+…+βrXr；選 r 用 F-test（joint）or t-test（single） | [[courses/ECON3334/10_nonlinear_regression]] |
| Log Transformations | linear-log ×0.01；log-linear ×100；log-log = elasticity（不用 convert） | [[courses/ECON3334/10_nonlinear_regression]] |
| Interaction Terms | ∂Y/∂X = β₁+β₃W；control vs interaction 係兩個獨立設計決策 | [[courses/ECON3334/10_nonlinear_regression]] |
| LPM (Linear Probability Model) | Pr(Y=1\|X) = β₀+β₁X；structural defect: unbounded prediction | [[courses/ECON3334/10_nonlinear_regression]] |
| Probit Model | Pr(Y=1\|X) = Φ(z-index)；marginal effect = φ(z)·β₁，varies with X | [[courses/ECON3334/10_nonlinear_regression]] |

---

## ECON3014 — Managerial Microeconomics

| 概念 | 一句話 | 筆記 |
|---|---|---|
| Completeness / Transitivity | Completeness = 任何兩 bundle 都可比較；Transitivity = 偏好前後一致 | [[courses/ECON3014/01_preferences_utility]] |
| Indifference Curves | 凸向原點；IC 不能相交；shape 決定 substitution effect | [[courses/ECON3014/01_preferences_utility]] |
| MRS | MU_x/MU_y；Diminishing MRS → convex IC | [[courses/ECON3014/01_preferences_utility]] |
| Budget Constraint | P_x·x + P_y·y = m；slope = −P_x/P_y | [[courses/ECON3014/02_budget_constraint_optimization]] |
| Consumer Optimum | Interior: MRS = P_x/P_y；bang per buck 相等 | [[courses/ECON3014/02_budget_constraint_optimization]] |
| Price Elasticity | E_d = (P/Q)·(∂Q/∂P) ≤ 0；Giffen goods 例外 | [[courses/ECON3014/03_elasticity]] |
| Linear Demand Elasticity | 彈性沿線性需求曲線由 0 (底) 到 −∞ (頂)，不是固定值 | [[courses/ECON3014/03_elasticity]] |
| Corner Solutions | Interior 解出現 x < 0 或 y < 0 → 強制到邊界 | [[courses/ECON3014/04_corner_solutions]] |
| Quasi-linear Utility | U = f(x)+y；interior x 與 income 無關；易出 corner solution | [[courses/ECON3014/04_corner_solutions]] |
| Substitution Effect | 價格改變後，保持 utility 不變嘅需求變化；always non-positive | [[courses/ECON3014/05_income_substitution_effects]] |
| Income Effect | 價格改變後嘅 real income 效果；inferior goods → negative | [[courses/ECON3014/05_income_substitution_effects]] |
| Perfect Complements | U = min(ax, by)；sub-effect = 0；只有 income effect | [[courses/ECON3014/05_income_substitution_effects]] |
| Slutsky vs Hicksian | Slutsky 補償到同一 bundle；Hicksian 補償到同一 utility | [[courses/ECON3014/05_income_substitution_effects]] |
| Marginal Product (MP) | MP_L = ∂Q/∂L；Cobb-Douglas 有 diminishing MP（α ∈ (0,1)） | [[courses/ECON3014/06_production_theory]] |
| MRTS | MP_L/MP_K；isoquant 嘅斜率；= w/r at cost min | [[courses/ECON3014/06_production_theory]] |
| Returns to Scale | CRS/IRS/DRS 由 α+β 決定（Cobb-Douglas）；≠ diminishing returns | [[courses/ECON3014/06_production_theory]] |
| Monopoly MR | MR = p + (dp/dq)q < p；price effect 令 MR 低過 AR | [[courses/ECON3014/07_monopoly]] |
| Monopoly No Supply Curve | 壟斷廠商冇 supply curve；Q 由 MR=MC + demand shape 共同決定 | [[courses/ECON3014/07_monopoly]] |
| Price Ceiling (Monopoly) | 適度上限可 ↑ 產量；P_c (MC=AR) 達到競爭均衡；P < AC → shutdown | [[courses/ECON3014/08_price_ceiling_monopoly]] |

---

## ACCT2200 — Managerial Accounting

| 概念 | 一句話 | 筆記 |
|---|---|---|
| Differential Analysis | 只比較各方案間「不同」的未來成本與收入 | [[courses/ACCT2200/01_relevant_costs_differential_analysis]] |
| Relevant Cost | 未來發生、且在方案間有差異的成本 | [[courses/ACCT2200/01_relevant_costs_differential_analysis]] |
| Sunk Cost | 已發生、不可回收 → 永遠不相關 | [[courses/ACCT2200/01_relevant_costs_differential_analysis]] |
| Make-or-Buy / Keep-or-Drop | 比較可避免成本 vs 差異收入；注意 opportunity cost | [[courses/ACCT2200/01_relevant_costs_differential_analysis]] |
| Standard Cost Card | 每單位「應該」花多少的藍圖：SQ×SP、SH×SR | [[courses/ACCT2200/02_standard_costing_variance_analysis]] |
| Price Variance | AQ×(SP−AP)；採購部門責任 | [[courses/ACCT2200/02_standard_costing_variance_analysis]] |
| Quantity / Efficiency Variance | (SQ*−AQ used)×SP；生產部門責任 | [[courses/ACCT2200/02_standard_costing_variance_analysis]] |
| Volume Variance | Flexible Budget − Master Budget；純產量差異 | [[courses/ACCT2200/02_standard_costing_variance_analysis]] |
| Decentralization | 決策下放；優：速度↑，缺：goal incongruence | [[courses/ACCT2200/03_responsibility_accounting_decentralization]] |
| Responsibility Centers | Cost / Revenue / Profit / Investment center | [[courses/ACCT2200/03_responsibility_accounting_decentralization]] |
| Balanced Scorecard | 4 perspectives：Financial、Customer、Internal Process、Learning & Growth | [[courses/ACCT2200/04_balanced_scorecard_roi]] |
| ROI (DuPont) | ROI = Margin × Asset Turnover；可能拒絕好項目 | [[courses/ACCT2200/04_balanced_scorecard_roi]] |
| Residual Income (RI) | RI = Operating Income − Required Rate×Assets；解決 ROI 拒絕問題 | [[courses/ACCT2200/04_balanced_scorecard_roi]] |
| Contribution Margin (CM) | Revenue − Variable Costs；每單位貢獻覆蓋固定成本的金額 | [[courses/ACCT2200/05_cvp_breakeven_dol]] |
| Break-even | Fixed Costs / CM per unit；OP = 0 | [[courses/ACCT2200/05_cvp_breakeven_dol]] |
| DOL | CM / Operating Income；銷量變1%→利潤變DOL% | [[courses/ACCT2200/05_cvp_breakeven_dol]] |
| Absorption Costing | Fixed MOH 進 product cost；production>sales → income↑ | [[courses/ACCT2200/06_absorption_vs_variable_costing]] |
| Variable Costing | Fixed MOH 為 period cost；income 只跟 sales 走 | [[courses/ACCT2200/06_absorption_vs_variable_costing]] |
| Production Budget | 生產量 = 銷售量 + 期末存貨 − 期初存貨 | [[courses/ACCT2200/07_production_flexible_master_budget]] |
| Flexible Budget | 按實際產量重算的預算；用來評核管理表現 | [[courses/ACCT2200/07_production_flexible_master_budget]] |
| Capital Budgeting (ARR/NPV/Payback) | ARR = 平均會計利潤/投資額，忽略時間價值；NPV 是黃金標準 | [[courses/ACCT2200/08_capital_budgeting]] |

---

## COMP1945 — AI and Data Analytics

| 概念 | 一句話 | 筆記 |
|---|---|---|
| EDA (Exploratory Data Analysis) | 建模前用圖表和統計了解數據分布、異常值、關係 | [[courses/COMP1945/01_eda_data_exploration]] |
| Histogram / Boxplot / Density Plot | 各有用途：boxplot 看四分位，density plot 看雙峰和重疊 | [[courses/COMP1945/01_eda_data_exploration]] |
| Regression vs Classification | Regression = 連續輸出；Classification = 類別輸出 | [[courses/COMP1945/02_ml_models_overview]] |
| Generative vs Discriminative | 生成模型學 P(X,Y)；判別模型學 P(Y\|X) | [[courses/COMP1945/02_ml_models_overview]] |
| Random Forest | Ensemble of trees + bagging + feature randomness；平均降低方差 | [[courses/COMP1945/03_random_forest_ensemble]] |
| Hyperparameter Tuning | 增大 depth / 減小 min node size → R²↑，但過深 = overfitting | [[courses/COMP1945/03_random_forest_ensemble]] |
| R² | 模型解釋 Y 變異的比例；test R² 才重要，train R²=1 = overfitting | [[courses/COMP1945/04_model_evaluation_metrics]] |
| MAE / RMSE | 預測誤差的大小（原單位）；RMSE 對大誤差懲罰更重 | [[courses/COMP1945/04_model_evaluation_metrics]] |
| Word Embeddings | 把詞表示為向量；相似上下文 → 相近向量 | [[courses/COMP1945/05_word_embeddings_nlp]] |
| Cosine Similarity | (u·v)/(‖u‖‖v‖)；反義詞因同語境而相似性高 | [[courses/COMP1945/05_word_embeddings_nlp]] |
| Distributional Semantics | 詞義由周圍詞決定；Word2Vec/GloVe 的核心假設 | [[courses/COMP1945/05_word_embeddings_nlp]] |
| Prompt Engineering | 清晰指定任務、格式、限制以引導 LLM 輸出 | [[courses/COMP1945/06_prompt_engineering_injection]] |
| Prompt Injection | 在輸入中嵌入對抗性指令以繞過 system prompt | [[courses/COMP1945/06_prompt_engineering_injection]] |

---

## SOSC1960 — Social Science

| 概念 | 一句話 | 筆記 |
|---|---|---|
| *(待補)* | — | — |

---

## Cross-Course Concept Map

| 概念 | ECON3334 | ECON3014 | ACCT2200 | COMP1945 |
|---|---|---|---|---|
| Regression / OLS | [[courses/ECON3334/05_ols_simple_regression]] | — | — | [[courses/COMP1945/03_random_forest_ensemble]] |
| Causal Inference | [[courses/ECON3334/08_causal_inference]] | — | — | — |
| Hypothesis Testing | [[courses/ECON3334/04_hypothesis_testing]] | — | — | — |
| R² / Model Fit | [[courses/ECON3334/05_ols_simple_regression]] | — | — | [[courses/COMP1945/04_model_evaluation_metrics]] |
| Classification / Probability | [[courses/ECON3334/10_nonlinear_regression]] (Probit/LPM) | — | — | [[courses/COMP1945/02_ml_models_overview]] |
| Optimization | — | [[courses/ECON3014/02_budget_constraint_optimization]] | — | — |
| Production Functions | — | [[courses/ECON3014/06_production_theory]] | — | — |
| Elasticity / Demand | — | [[courses/ECON3014/03_elasticity]] | — | — |
| Relevant Cost / Margin | — | [[courses/ECON3014/07_monopoly]] | [[courses/ACCT2200/01_relevant_costs_differential_analysis]] | — |
| Performance Measurement | — | — | [[courses/ACCT2200/04_balanced_scorecard_roi]] | [[courses/COMP1945/04_model_evaluation_metrics]] |
