# ECON3334 — Map of Content
*考前快速複習用。細節見各筆記。*

---

## 概念一句話定義

| 概念 | 一句話 | 筆記 |
|---|---|---|
| **Statistical Inference** | 用 sample 對 population 做出推斷；三支柱：LLN（sampling 可行）、CLT（可用 Normal table）、SE（估計精度） | [[01_statistical_inference]] |
| **Variance Rules** | Var(cX) = c²Var(X)；Var(Y₁+Y₂) 有 Cov 交叉項，只在 independent 時才能省略 | [[02_variance_rules]] |
| **Distributions** | χ²(k) = k 個標準常態的平方和；t = Z/√(χ²/k)；F = 兩個 χ²/df 之比 | [[03_distributions]] |
| **Hypothesis Testing** | 假設 H₀ 為真，問「這筆資料有多異常」；size = α = P(Type I)；power = 1−β = P(正確拒絕) | [[04_hypothesis_testing]] |
| **OLS Simple Regression** | 最小化 SSR，估計條件期望 E(Y\|X)；β̂₁ = Cov(X,Y)/Var(X) | [[05_ols_simple_regression]] |
| **OLS Properties** | 由 FOC 保證：Σûᵢ=0、Σûᵢ Xᵢ=0、回歸線過(X̄,Ȳ)、TSS=ESS+SSR；LSA4=無完全共線性；LSA5=homoskedasticity；LSA6=normality（小樣本才需要） | [[06_ols_properties]] |
| **Heteroskedasticity** | Var(u\|X) 不是常數 → 破壞 SE 公式，不破壞 β̂ 的 unbiasedness；解法：用 Robust SE | [[07_heteroskedasticity]] |
| **Causal Inference / OVB** | OVB = 省略了同時影響 Y 且與 X 相關的變數；更大的 n 無法修復；bias = β₂·δ̃₁ | [[08_causal_inference]] |
| **Multiple Regression** | k 個 regressors，β̂ᵢ 是 partial effect；Adjusted R² 懲罰多加變數；multicollinearity 脹 SE 不偏 β̂；選變數靠 theory/OVB，唔係靠 t/F 顯著性 | [[09_multiple_regression]] |
| **Non-linear Regression** | 非線性模型的邊際效應唔係常數；必須用 before-and-after 法；polynomial、log、interaction 係三個獨立設計決策 | [[10_nonlinear_regression]] |
| **Polynomial Regression** | Y = β₀+β₁X+β₂X²+…；選 r 用 F-test（joint null）或 t-test（single null）；β₁ alone 唔可以解讀 | [[10_nonlinear_regression]] |
| **Log Transformations** | linear-log → ×0.01；log-linear → ×100；log-log → elasticity（唔用 convert） | [[10_nonlinear_regression]] |
| **Interaction Terms** | ∂Y/∂X = β₁ + β₃W；β₁ = effect when W=0；multicollinearity between W and XW → 用 joint F-test | [[10_nonlinear_regression]] |
| **LPM / Probit** | LPM structural defect: probability can exceed [0,1]；Probit: Pr = Φ(z-index)，marginal effect = φ(z)·β₁（non-constant） | [[10_nonlinear_regression]] |

---

## 重要公式清單

### 統計基礎
$$SE(\bar Y) = \frac{\sigma_Y}{\sqrt{n}} \qquad \text{Var}(\bar Y) = \frac{\sigma_Y^2}{n} \text{ (iid)}$$

$$\text{Var}(cX) = c^2\text{Var}(X) \qquad \text{Var}(Y_1+Y_2) = \sigma_{Y_1}^2 + \sigma_{Y_2}^2 + 2\sigma_{Y_1Y_2}$$

### 分佈速查表

| 分佈 | E(X) | Var(X) | 支撐 |
|---|---|---|---|
| Bernoulli(p) | p | p(1−p) | {0,1} |
| Normal(μ,σ²) | μ | σ² | (−∞,∞) |
| Uniform(a,b) | (a+b)/2 | (b−a)²/12 | [a,b] |
| χ²(k) | k | 2k | [0,∞) |

$$\chi^2(k) = Z_1^2+\cdots+Z_k^2 \qquad t = \frac{Z}{\sqrt{\chi^2(k)/k}} \qquad F(q,m) = \frac{\chi^2(q)/q}{\chi^2(m)/m}$$

### OLS
$$\hat\beta_1 = \frac{\sum(X_i-\bar X)(Y_i-\bar Y)}{\sum(X_i-\bar X)^2} \qquad \hat\beta_0 = \bar Y - \hat\beta_1\bar X$$

$$TSS = ESS + SSR \qquad R^2 = 1 - \frac{SSR}{TSS} \qquad \bar Y = \hat\beta_0 + \hat\beta_1\bar X$$

$$SER = \sqrt{\frac{SSR}{n-2}} \qquad s_Y = \sqrt{\frac{TSS}{n-1}} \qquad TSS = (n-1)s_Y^2$$

**從 SER、R²、n 反推 s_Y：**
$$SSR = (n-2)\cdot SER^2 \;\to\; TSS = \frac{SSR}{1-R^2} \;\to\; s_Y = \sqrt{\frac{TSS}{n-1}}$$

### 假設檢定
$$t = \frac{\hat\beta_1 - \beta_{1,0}}{SE(\hat\beta_1)} \qquad 95\%\ CI:\ \hat\beta_1 \pm 1.96\cdot SE(\hat\beta_1)$$

### OVB
$$\text{bias}(\hat\beta_1) = \beta_2 \cdot \tilde\delta_1$$
*β₂ = 被省略變數對 Y 的真實效果；δ̃₁ = 被省略變數 regress on X 的係數*

### Multiple Regression
$$\bar R^2 = 1 - \frac{n-1}{n-k-1}\cdot(1-R^2) \qquad SER = \sqrt{\frac{SSR}{n-k-1}}$$

$$F = \frac{(SSR_r - SSR_{ur})/q}{SSR_{ur}/(n-k-1)} \qquad \text{BP test: } LM = n\cdot R^2 \sim \chi^2(q)$$

### Non-linear Regression (Ch.8)
$$\Delta Y = f(X_1 + \Delta X_1, X_2, \ldots) - f(X_1, X_2, \ldots) \quad \text{(before-and-after)}$$

| Spec | β₁ interpretation | Conversion |
|---|---|---|
| Linear-log: Y = β₀+β₁ ln(X) | Y changes 0.01·β₁ units per 1% ↑ X | ×0.01 |
| Log-linear: ln(Y) = β₀+β₁ X | Y changes 100·β₁ % per 1 unit ↑ X | ×100 |
| Log-log: ln(Y) = β₀+β₁ ln(X) | Elasticity: Y changes β₁ % per 1% ↑ X | none |

$$\text{Interaction: }\frac{\partial Y}{\partial X} = \beta_1 + \beta_3 W \qquad SE(\hat\beta_1 + W\hat\beta_3) = \sqrt{SE_1^2 + W^2 SE_3^2 + 2W\widehat{Cov}_{13}}$$

$$\text{Probit: }\Pr(Y=1|X) = \Phi(\beta_0+\beta_1 X) \qquad \frac{\partial \Pr}{\partial X} = \phi(z)\cdot\beta_1 \text{ (varies with X)}$$

---

## 考試陷阱速查

### 統計 / 分佈
| 陷阱 | 正確 |
|---|---|
| SE = SD | SE = σ/√n，隨 n 縮小；SD 量 Y 自身離散，跟 n 無關 |
| Var(cX) = c·Var(X) | 必須平方：**c²**·Var(X) |
| 兩變數不相關就能省 Cov | 只有 **independent** 才能省，uncorrelated ≠ independent |
| χ² 是對稱分佈 | 右偏，只在 k 很大時才近似對稱 |
| size + power = 1 | **FALSE**：兩者在不同 conditional world 下計算，不能相加 |
| 較大 n 同時降低 Type I 和 Type II | n 只降低 **Type II**（β）；Type I（α）是你自己設定的 |

### OLS / 回歸
| 陷阱 | 正確 |
|---|---|
| TSS = s_Y | TSS = **(n−1)·s_Y²**；SER² = SSR/(n−2) |
| 加大 n 可修復 OVB | OVB 是 consistency failure，不是 precision issue；n 愈大只是更精確地收斂到**錯誤**的數值 |
| Heteroskedasticity 使 β̂ 有偏 | 只破壞 **SE 公式**，β̂ 仍 unbiased（只需 LSA1: E(u\|X)=0） |
| E(u\|X)=0 等同於 E(uX)=0 | E(u\|X)=0 更強：保證 u 與**任意** h(X) 不相關 |
| OLS 線不一定過 (X̄,Ȳ) | 只要有 intercept，**一定**過 (X̄,Ȳ)——由 FOC 保證 |
| R² 隨加變數一定更好 | Adjusted R² 懲罰 df，可以是**負數** |
| Multicollinearity 使 β̂ 有偏 | 只讓 **SE 膨脹**；β̂ 仍 unbiased and consistent |
| F(q,m) = F(m,q) | 順序不能換：q = 分子 (restrictions)，m = 分母 (residual df) |
| 多個 t-test 等於 joint F-test | 多個 t-test 膨脹 Type I error；joint hypothesis → **F-test** |
| Robust SE 一定比 homo SE 大 | 無固定大小關係，取決於資料 |
| "Fail to reject → effect probably true" | 顛倒了：fail to reject = 冇足夠證據顯示 β ≠ 0，唔係話 effect 係 true |
| "1% significant → 99% confident" | Significance level = Type I error rate α，唔係對結論嘅信心程度 |
| "Either β₁ or β₂ ≠ 0"（reject F-test） | 應為 "**at least one** of β₁, β₂ ≠ 0"；either 暗示 exactly one |
| LSA6 (normality) 永遠必需 | 只需要在**小樣本 + homoskedasticity** 組合下保證 exact F；大 n 靠 CLT |
| 高 corr(X₂, X₃) 會脹 SE(β̂₁) | 只有 X₂, X₃ 同時能預測 **X₁** 才影響；control 之間的相關性本身不影響 β̂₁ 精度 |
| 可以用 t/F 顯著性決定要唔要 drop control | 選變數靠 **theory/OVB**；insignificant control 如果防止 OVB 就要留 |
| Linear-log: 1% ↑ X → β₁ units ↑ Y | 1% = 0.01 → **0.01·β₁** units（唔係 β₁ 本身） |
| Log-linear: β₁ = 0.10 = "0.1%" | β₁ 係分數 → **×100** → 10% |
| β₁ in interaction = overall effect of X | β₁ = effect **when W = 0** only |
| H₀ 寫 β̂₃ = 0（有 hat） | H₀ 必須係 population parameter：**β₃ = 0**（冇 hat） |
| LSA1 violation 寫 E(u\|X) ≠ E(u) | 標準寫法：**E(u\|X) ≠ 0** |
| "Multicollinearity doesn't affect β̂" | 唔影響 **E(β̂)**（unbiased）；每次樣本的 β̂ 仍受影響（SE 大） |
| β₁ in probit = marginal effect on probability | β₁ = effect on **z-index**；probability 的邊際效應 = **φ(z)·β₁** |
| W and XW insignificant individually → both irrelevant | Multicollinearity signature → use **joint F-test** |
| "W is just a control, no need for interaction" | Control (OVB) ≠ interaction (heterogeneous effects)：兩個獨立決策 |

---

## 各筆記連結

- [[01_statistical_inference]] — LLN · CLT · SE · unbiased / consistent / efficient
- [[02_variance_rules]] — Var(cX) · Var sum rule · cross terms · corr ≤ 1 proof
- [[03_distributions]] — Bernoulli · Normal · Uniform · χ² · t · F
- [[04_hypothesis_testing]] — Type I/II · size · power · CI ↔ test equivalence
- [[05_ols_simple_regression]] — β̂₀ β̂₁ · TSS/ESS/SSR · R² · SER vs SD
- [[06_ols_properties]] — Σûᵢ=0 · 過(X̄,Ȳ) · TSS=ESS+SSR proof · LSA1–6 · LSA6 小樣本才需要
- [[07_heteroskedasticity]] — Robust SE · homo vs hetero · White / Breusch-Pagan test
- [[08_causal_inference]] — 因果 vs 相關 · RCT · OVB formula · selection on observables
- [[09_multiple_regression]] — Adjusted R² · multicollinearity · R₁² · Frisch-Waugh · F-test · variable selection vs inference
- [[10_nonlinear_regression]] — before-and-after · polynomial order · log specs (linear-log/log-linear/log-log) · interaction terms · LPM · probit z-index
