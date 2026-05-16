# ECON3014 — Map of Content
*考前快速複習用。細節見各筆記。*

---

## 概念一句話定義

| 概念 | 一句話 | 筆記 |
|---|---|---|
| **Preferences (Completeness/Transitivity)** | Completeness = 任何兩個 bundle 都可以比較；Transitivity = 比較要前後一致 | [[01_preferences_utility]] |
| **Indifference Curves / MRS** | IC 凸向原點；MRS = MU_x/MU_y；沿 IC 向右，MRS 遞減 | [[01_preferences_utility]] |
| **Budget Constraint & Optimization** | 最優化條件：MRS = P_x/P_y，即 MU_x/P_x = MU_y/P_y（bang per buck 相等） | [[02_budget_constraint_optimization]] |
| **Price Elasticity** | E_d = (P/Q)·(∂Q/∂P)；正常 goods 永遠 ≤ 0；線性需求曲線由 0 變到 −∞ | [[03_elasticity]] |
| **Corner Solutions** | Interior 解出現負數量 → 強制 corner；Quasi-linear utility 最常見 | [[04_corner_solutions]] |
| **Income & Substitution Effects** | Total effect = Sub effect + Income effect；Perfect complements sub-effect = 0 | [[05_income_substitution_effects]] |
| **Production Theory (MP/MRTS)** | MP_L = ∂Q/∂L；MRTS = MP_L/MP_K；Cobb-Douglas α+β 判斷 returns to scale | [[06_production_theory]] |
| **Monopoly MR** | MR = p + (dp/dq)q < p；MR = MC 決定 Q，AR 讀出 P；冇 supply curve | [[07_monopoly]] |
| **Price Ceiling on Monopoly** | 適度管制可 ↑ 產量 ↓ 價格；P_c = MC∩AR 最優；P < AC → shutdown | [[08_price_ceiling_monopoly]] |

---

## 重要公式清單

### 消費者理論
$$MRS_{xy} = \frac{MU_x}{MU_y} \qquad \text{Interior optimum: } MRS = \frac{P_x}{P_y}$$

$$\text{Budget line: } P_x x + P_y y = m \qquad \text{Slope} = -\frac{P_x}{P_y}$$

**Cobb-Douglas** $U = x^\alpha y^\beta$:
$$MRS = \frac{\alpha}{\beta} \cdot \frac{y}{x} \qquad x^* = \frac{\alpha}{\alpha+\beta}\cdot\frac{m}{P_x} \qquad y^* = \frac{\beta}{\alpha+\beta}\cdot\frac{m}{P_y}$$

**Quasi-linear** $U = f(x) + y$:
$$\text{Interior: } f'(x) = \frac{P_x}{P_y} \quad \text{(independent of m)}$$
$$\text{Corner: if interior gives } y < 0, \text{ set } y = 0, \; x = m/P_x$$

### 彈性
$$E_d = \frac{P}{Q} \cdot \frac{\partial Q}{\partial P} \qquad \text{Linear demand } Q = a-bP: \; E_d = \frac{-bP}{a-bP}$$

### 生產理論
$$MP_L = \frac{\partial Q}{\partial L} \qquad MP_K = \frac{\partial Q}{\partial K} \qquad MRTS_{LK} = \frac{MP_L}{MP_K} = \frac{\alpha K}{\beta L} \text{ (Cobb-Douglas)}$$

$$\text{Returns to scale (Cobb-Douglas):} \quad f(tL, tK) = t^{\alpha+\beta} \cdot f(L,K)$$

### 壟斷
$$MR = p + \frac{dp}{dq} \cdot q < p \qquad \text{Lerner Index: } \frac{P-MC}{P} = \frac{1}{|E_d|}$$

---

## 考試陷阱速查

| 陷阱 | 正確 |
|---|---|
| Completeness 同 Transitivity 係同一回事 | Completeness = 可比較；Transitivity = 一致 |
| IC 向上斜（for normal goods） | 正常 IC 向**下**斜 |
| MRS = price ratio → 一定係 interior solution | 解出嚟有負數量 → corner solution |
| Quasi-linear utility 嘅 x 需求取決於 income | Interior demand for x 係 **income independent**（只有 y 用盡 income） |
| 線性需求曲線嘅彈性係固定 | 彈性由 0（底部）變到 −∞（頂部），**不是**固定的 |
| α − 1 ≤ 0 (Cobb-Douglas 遞減回報) | 應為**嚴格** < 0，因為 α ∈ (0,1)（open interval） |
| Perfect complements 有 substitution effect | Sub-effect = **0**，只有 income effect |
| 壟斷廠商冇 supply curve（靠 MC 讀價格） | 壟斷廠商冇 supply curve；**價格從 AR (demand) 讀** |
| 壟斷廠商用 MC 讀 P | 用 MR = MC 搵 Q*，然後**垂直向上**到 AR curve 讀 P |
| Price ceiling 必定製造 shortage | 只喺 competitive market 係咁。壟斷廠商嘅適度上限會**增加產量** |
| Competitive outcome 喺壟斷下冇可能達到 | 設 ceiling = P_c（MC = AR 嗰點）可以達到 |

---

## 各筆記連結

- [[01_preferences_utility]] — Completeness · Transitivity · IC convexity · MRS · Cobb-Douglas MRS
- [[02_budget_constraint_optimization]] — Budget line · MRS = P_x/P_y · bang per buck · rotation
- [[03_elasticity]] — E_d < 0 · Giffen goods · linear demand elasticity varies
- [[04_corner_solutions]] — Interior fails → corner · quasi-linear utility · stamps/twinkies example
- [[05_income_substitution_effects]] — Slutsky vs Hicksian · perfect complements (sub=0) · Giffen goods
- [[06_production_theory]] — MP · MRTS · Cobb-Douglas · returns to scale · strict inequalities
- [[07_monopoly]] — MR formula · MR < p · MR = MC rule · no supply curve · Lerner Index
- [[08_price_ceiling_monopoly]] — New MR shape · 4 scenarios · P_c competitive outcome · shutdown
