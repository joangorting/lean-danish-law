import DkRules.Indexation

/-!
# Personskatteloven (2026 Rules) — Exact Rational Formalization in Core Lean 4

Pure Core Lean 4 (zero Mathlib, zero floats, zero `sorry`, zero `native_decide`).

Verbatim statutory basis:
- `A20210128429` (`LBKH /eli/lta/2021/1284`): Personskatteloven base consolidation
- `A20230156430` (`LOVC /eli/lta/2023/1564`): Unified personfradrag (§ 10, stk. 1: 39.350 kr. 2010-niveau)
- `A20240010830` (`LOVC /eli/lta/2024/108`): Bundskat 12,01% for 2024+ (§ 6, stk. 2)
- `A20240048230` (`LOVC /eli/lta/2024/482`, effective income year 2026 per § 10, stk. 4):
  - `§ 5`: State tax = bundskat (§ 6) + mellemskat (§ 7) + topskat (§ 7 a) + toptopskat (§ 8) + ...
  - `§ 7`: Mellemskat = 7,5% above 467.000 kr. (2010-niveau; 641.200 kr. in 2026)
  - `§ 7 a`: Topskat = 7,5% above 566.500 kr. (2010-niveau; 777.900 kr. in 2026)
  - `§ 8`: Toptopskat = 5,0% above 1.888.300 kr. (2010-niveau; 2.592.700 kr. in 2026)
  - `§ 19, stk. 1`: Det skrå skatteloft = 44,57% capping `bundskat + mellemskat + kommuneskat`
    (reduces mellemskat rate; topskat and toptopskat are NOT capped by § 19!)
  - `§ 19, stk. 2`: Kapitalindkomst-skatteloft = 42,0% capping `bundskat + mellemskat + kommuneskat`

## Unit Convention (Exact Arithmetic — Zero Floats!)
- Incomes and thresholds are in whole kroner (`Nat`, `kr`).
- Tax rates are in basis points (`bps`, `1 bps = 1/10_000 = 0.01%`), e.g.:
  `12.01% ↦ 1201`, `7.50% ↦ 750`, `5.00% ↦ 500`, `44.57% ↦ 4457`, `25.00% ↦ 2500`.
- Exact tax amounts are in **ten-thousandths of a krone** (`1/10_000 kr = 0.01 øre`), so
  `tax(y)` is an exact integer numerator over `10_000` with zero truncation noise.
  Accordingly, a 1-krone increase in income (`y → y + 1`) changes exact tax by
  literally the exact marginal rate in basis points (`bps`)!
-/

namespace DkRules.Personskat

open DkRules.Indexation

/-- Statutory rate and threshold parameters for Personskatteloven (2026 structure).
    Separates statutory fixed rates (`bundBps`, `mellemBps`, `topBps`, `toptopBps`, `skatteloftBps`)
    from annual § 20-regulated krone thresholds and the taxpayer's municipal rate (`kommuneBps`). -/
structure TaxParams where
  -- Statutory rates in basis points (1 bps = 0.01% = 1/10000):
  bundBps           : Nat := 1201   -- § 6, stk. 2 (A20240010830): 12,01%
  mellemBps         : Nat :=  750   -- § 7, stk. 1 & 3 (A20240048230): 7,50%
  topBps            : Nat :=  750   -- § 7 a, stk. 1 (A20240048230): 7,50%
  toptopBps         : Nat :=  500   -- § 8, stk. 1 (A20240048230): 5,00%
  skatteloftPersBps : Nat := 4457   -- § 19, stk. 1 (A20240048230): 44,57%
  skatteloftKapBps  : Nat := 4200   -- § 19, stk. 2 (A20240048230): 42,00%
  -- Taxpayer's municipal income tax rate in bps (e.g. 2500 = 25,00%):
  kommuneBps        : Nat
  -- Optional church tax (kirkeskat) in bps (excluded from § 19 skatteloft!):
  kirkeBps          : Nat := 0
  -- § 20-regulated krone thresholds:
  personfradragKr   : Nat
  kapitalGrKr       : Nat
  mellemGrKr        : Nat
  topGrKr           : Nat
  toptopGrKr        : Nat
  -- Statutory ordering invariant:
  h_order : personfradragKr ≤ mellemGrKr ∧ mellemGrKr ≤ topGrKr ∧ topGrKr ≤ toptopGrKr
  deriving Repr

/-- Exact 2026 statutory parameters for a given municipal rate `kommuneBps` (and optional `kirkeBps`),
    using the kernel-derived § 20 thresholds (`R_2026 = 137.3`). -/
def params2026 (kommuneBps : Nat) (kirkeBps : Nat := 0) : TaxParams where
  kommuneBps      := kommuneBps
  kirkeBps        := kirkeBps
  personfradragKr := personfradrag2026
  kapitalGrKr     := kapitalGr2026
  mellemGrKr      := mellemskatGr2026
  topGrKr         := topskatGr2026
  toptopGrKr      := toptopskatGr2026
  h_order         := by decide

/-- Verbatim un-indexed 2010-niveau statutory base parameters (for comparison against § 20). -/
def params2010Base (kommuneBps : Nat) (kirkeBps : Nat := 0) : TaxParams where
  kommuneBps      := kommuneBps
  kirkeBps        := kirkeBps
  personfradragKr := basePersonfradrag2010
  kapitalGrKr     := baseKapitalGr2010
  mellemGrKr      := baseMellemskatGr2010
  topGrKr         := baseTopskatGr2010
  toptopGrKr      := baseToptopskatGr2010
  h_order         := by decide

/-- Effective mellemskat rate in bps after applying Personskatteloven § 19, stk. 1
    (det skrå skatteloft for personlig indkomst = 44,57%).
    If `bund + mellem + kommune > skatteloftPers`, mellemskat is reduced by the excess
    (truncated at 0 via `Nat` subtraction). -/
def effMellemPersBps (p : TaxParams) : Nat :=
  p.mellemBps - ((p.bundBps + p.mellemBps + p.kommuneBps) - p.skatteloftPersBps)

/-- Effective mellemskat rate in bps on positive net capital income after § 19, stk. 2 (42,0%). -/
def effMellemKapBps (p : TaxParams) : Nat :=
  p.mellemBps - ((p.bundBps + p.mellemBps + p.kommuneBps) - p.skatteloftKapBps)

/-- Base income tax (`bundskat + kommuneskat + kirkeskat`) net of `personfradrag` (§§ 6, 9, 10),
    in exact `1/10_000 kr.` units.
    Statutory basis note: under *personskatteloven* § 6 (`bundskat`) is levied on `personlig
    indkomst + positiv nettokapitalindkomst`, whereas `kommuneskat` and `kirkeskat` are levied
    on `skattepligtig indkomst` (= `personlig indkomst + nettokapitalindkomst - ligningsmæssige
    fradrag`). Under the zero-capital-income and zero-`ligningsmæssige fradrag` assumption used
    in `totalPersonalTax`, `skattepligtig indkomst = personlig indkomst = y`, so `personfradrag`
    offsets all three taxes at their exact rates (`§ 9`), giving
    `(bund + kommune + kirke) * max(0, y - personfradrag)`. -/
def baseTaxNet (p : TaxParams) (y : Nat) : Nat :=
  (p.bundBps + p.kommuneBps + p.kirkeBps) * (y - p.personfradragKr)

/-- Net mellemskat on personal income `y` (§ 7, stk. 3 minus § 19, stk. 1 nedslag),
    in exact `1/10_000 kr.` units. -/
def mellemskatNet (p : TaxParams) (y : Nat) : Nat :=
  effMellemPersBps p * (y - p.mellemGrKr)

/-- Topskat on personal income `y` (§ 7 a — NOT subject to § 19 skatteloft!),
    in exact `1/10_000 kr.` units. -/
def topskat (p : TaxParams) (y : Nat) : Nat :=
  p.topBps * (y - p.topGrKr)

/-- Toptopskat on personal income `y` (§ 8 — NOT subject to § 19 skatteloft!),
    in exact `1/10_000 kr.` units. -/
def toptopskat (p : TaxParams) (y : Nat) : Nat :=
  p.toptopBps * (y - p.toptopGrKr)

/-- Total personal income tax (`bundskat + kommuneskat + kirkeskat - personfradrag + mellemskat
    [net of § 19] + topskat + toptopskat`) for a single taxpayer with personal income `y` (kr.)
    and zero net capital income, in exact `1/10_000 kr.` units. -/
def totalPersonalTax (p : TaxParams) (y : Nat) : Nat :=
  baseTaxNet p y + mellemskatNet p y + topskat p y + toptopskat p y

/-- Floor projection to whole kroner (for display / cross-checking). -/
def toWholeKrFloor (exactTenThousandths : Nat) : Nat :=
  exactTenThousandths / 10000

/-- Net mellemskat on positive net capital income `k` above `kapitalGrKr` when personal income
    is `y` (§ 7, stk. 4 minus § 19, stk. 2 nedslag), in exact `1/10_000 kr.` units. -/
def kapitalMellemskatNet (p : TaxParams) (y k : Nat) : Nat :=
  let kAbove := k - p.kapitalGrKr
  let combinedExcess := (y + kAbove) - p.mellemGrKr
  let persExcess := y - p.mellemGrKr
  effMellemKapBps p * (combinedExcess - persExcess)

/-! ## Core Formal Theorems (0 sorry, 0 native_decide) -/

/-- Helper theorem: `(y + 1 - T) - (y - T)` is `0` if `y < T` and `1` if `T ≤ y`. -/
theorem sub_step (y T : Nat) :
    (y + 1 - T) = (y - T) + (if T ≤ y then 1 else 0) := by
  split <;> omega

/-- Helper theorem: exact increment of a linear bracket `r * (y - T)` when income increases by 1 kr. -/
theorem bracket_step (r y T : Nat) :
    r * (y + 1 - T) = r * (y - T) + (if T ≤ y then r else 0) := by
  rw [sub_step]
  split <;> simp [Nat.mul_add]

/-- 1. Non-negativity & zero-income normalization: at `y = 0`, total tax is `0`. -/
theorem totalPersonalTax_zero (p : TaxParams) :
    totalPersonalTax p 0 = 0 := by
  unfold totalPersonalTax baseTaxNet mellemskatNet topskat toptopskat
  simp

/-- 2. Exact § 19, stk. 1 Skatteloft Invariant:
    Whenever `bund + kommune ≤ skatteloftPers` (i.e., `kommune ≤ 32,56%` in 2026 — satisfied by
    every municipality in Denmark), `bund + kommune + effMellemPers ≤ skatteloftPers` (`44,57%`). -/
theorem effMellemPersBps_skatteloft (p : TaxParams)
    (h : p.bundBps + p.kommuneBps ≤ p.skatteloftPersBps) :
    p.bundBps + p.kommuneBps + effMellemPersBps p ≤ p.skatteloftPersBps := by
  unfold effMellemPersBps
  omega

/-- Exact § 19, stk. 2 Capital-Income Skatteloft Invariant (`42,00%`). -/
theorem effMellemKapBps_skatteloft (p : TaxParams)
    (h : p.bundBps + p.kommuneBps ≤ p.skatteloftKapBps) :
    p.bundBps + p.kommuneBps + effMellemKapBps p ≤ p.skatteloftKapBps := by
  unfold effMellemKapBps
  omega

/-- Exact condition under which the § 19, stk. 1 skatteloft binds in 2026:
    `bundskat (12.01%) + mellemskat (7.50%) + kommuneskat > 44.57%  ↔  kommuneskat > 25.06%`. -/
theorem skatteloft_binds_iff_2026 (kommuneBps : Nat) :
    effMellemPersBps (params2026 kommuneBps) < 750 ↔ kommuneBps > 2506 := by
  unfold effMellemPersBps params2026
  dsimp
  omega

/-- 3. Exact 1-krone Marginal Tax Increment Formula (piecewise across all 5 statutory brackets). -/
def marginalTaxRateBps (p : TaxParams) (y : Nat) : Nat :=
  (if p.personfradragKr ≤ y then p.bundBps + p.kommuneBps + p.kirkeBps else 0) +
  (if p.mellemGrKr ≤ y then effMellemPersBps p else 0) +
  (if p.topGrKr ≤ y then p.topBps else 0) +
  (if p.toptopGrKr ≤ y then p.toptopBps else 0)

theorem totalPersonalTax_step (p : TaxParams) (y : Nat) :
    totalPersonalTax p (y + 1) = totalPersonalTax p y + marginalTaxRateBps p y := by
  unfold totalPersonalTax baseTaxNet mellemskatNet topskat toptopskat marginalTaxRateBps
  rw [bracket_step _ y p.personfradragKr,
      bracket_step _ y p.mellemGrKr,
      bracket_step _ y p.topGrKr,
      bracket_step _ y p.toptopGrKr]
  omega

/-- 4. Global Monotonicity: `totalPersonalTax` is monotone non-decreasing for all `y1 ≤ y2`. -/
theorem totalPersonalTax_mono (p : TaxParams) {y1 y2 : Nat} (h : y1 ≤ y2) :
    totalPersonalTax p y1 ≤ totalPersonalTax p y2 := by
  unfold totalPersonalTax baseTaxNet mellemskatNet topskat toptopskat
  have h1 : y1 - p.personfradragKr ≤ y2 - p.personfradragKr := Nat.sub_le_sub_right h _
  have h2 : y1 - p.mellemGrKr ≤ y2 - p.mellemGrKr := Nat.sub_le_sub_right h _
  have h3 : y1 - p.topGrKr ≤ y2 - p.topGrKr := Nat.sub_le_sub_right h _
  have h4 : y1 - p.toptopGrKr ≤ y2 - p.toptopGrKr := Nat.sub_le_sub_right h _
  have m1 := Nat.mul_le_mul_left (p.bundBps + p.kommuneBps + p.kirkeBps) h1
  have m2 := Nat.mul_le_mul_left (effMellemPersBps p) h2
  have m3 := Nat.mul_le_mul_left p.topBps h3
  have m4 := Nat.mul_le_mul_left p.toptopBps h4
  omega

/-- 5. Exact Marginal Rate Monotonicity (Progressivity):
    Because every bracket rate is non-negative and thresholds are ordered,
    the statutory marginal tax rate is monotone non-decreasing across all incomes! -/
theorem marginalTaxRateBps_mono (p : TaxParams) {y1 y2 : Nat} (h : y1 ≤ y2) :
    marginalTaxRateBps p y1 ≤ marginalTaxRateBps p y2 := by
  unfold marginalTaxRateBps
  split <;> split <;> split <;> split <;>
  split <;> split <;> split <;> split <;> omega

/-- 6. Exact 5-Region Piecewise Marginal Tax Characterization. -/
theorem marginalTaxRate_region1 (p : TaxParams) {y : Nat} (h : y < p.personfradragKr) :
    marginalTaxRateBps p y = 0 := by
  have ⟨h1, h2, h3⟩ := p.h_order
  unfold marginalTaxRateBps
  simp only [if_neg (show ¬p.personfradragKr ≤ y by omega),
             if_neg (show ¬p.mellemGrKr ≤ y by omega),
             if_neg (show ¬p.topGrKr ≤ y by omega),
             if_neg (show ¬p.toptopGrKr ≤ y by omega)]

theorem marginalTaxRate_region2 (p : TaxParams) {y : Nat}
    (hlo : p.personfradragKr ≤ y) (hhi : y < p.mellemGrKr) :
    marginalTaxRateBps p y = p.bundBps + p.kommuneBps + p.kirkeBps := by
  have ⟨h1, h2, h3⟩ := p.h_order
  unfold marginalTaxRateBps
  simp only [if_pos hlo,
             if_neg (show ¬p.mellemGrKr ≤ y by omega),
             if_neg (show ¬p.topGrKr ≤ y by omega),
             if_neg (show ¬p.toptopGrKr ≤ y by omega)]
  omega

theorem marginalTaxRate_region3 (p : TaxParams) {y : Nat}
    (hlo : p.mellemGrKr ≤ y) (hhi : y < p.topGrKr) :
    marginalTaxRateBps p y = p.bundBps + p.kommuneBps + p.kirkeBps + effMellemPersBps p := by
  have ⟨h1, h2, h3⟩ := p.h_order
  unfold marginalTaxRateBps
  simp only [if_pos (show p.personfradragKr ≤ y by omega),
             if_pos hlo,
             if_neg (show ¬p.topGrKr ≤ y by omega),
             if_neg (show ¬p.toptopGrKr ≤ y by omega)]
  omega

theorem marginalTaxRate_region4 (p : TaxParams) {y : Nat}
    (hlo : p.topGrKr ≤ y) (hhi : y < p.toptopGrKr) :
    marginalTaxRateBps p y =
      p.bundBps + p.kommuneBps + p.kirkeBps + effMellemPersBps p + p.topBps := by
  have ⟨h1, h2, h3⟩ := p.h_order
  unfold marginalTaxRateBps
  simp only [if_pos (show p.personfradragKr ≤ y by omega),
             if_pos (show p.mellemGrKr ≤ y by omega),
             if_pos hlo,
             if_neg (show ¬p.toptopGrKr ≤ y by omega)]
  omega

theorem marginalTaxRate_region5 (p : TaxParams) {y : Nat} (hlo : p.toptopGrKr ≤ y) :
    marginalTaxRateBps p y =
      p.bundBps + p.kommuneBps + p.kirkeBps + effMellemPersBps p + p.topBps + p.toptopBps := by
  have ⟨h1, h2, h3⟩ := p.h_order
  unfold marginalTaxRateBps
  simp only [if_pos (show p.personfradragKr ≤ y by omega),
             if_pos (show p.mellemGrKr ≤ y by omega),
             if_pos (show p.topGrKr ≤ y by omega),
             if_pos hlo]

/-- General marginal rate bounds for any `TaxParams` (fast, zero kernel threshold reduction!). -/
theorem marginalTaxRate_bounds_general (p : TaxParams) (y : Nat) :
    (y < p.topGrKr → marginalTaxRateBps p y ≤ p.bundBps + p.kommuneBps + p.kirkeBps + effMellemPersBps p) ∧
    (y < p.toptopGrKr → marginalTaxRateBps p y ≤ p.bundBps + p.kommuneBps + p.kirkeBps + effMellemPersBps p + p.topBps) ∧
    marginalTaxRateBps p y ≤ p.bundBps + p.kommuneBps + p.kirkeBps + effMellemPersBps p + p.topBps + p.toptopBps := by
  have ⟨h1, h2, h3⟩ := p.h_order
  unfold marginalTaxRateBps
  refine ⟨?_, ?_, ?_⟩
  · intro hy
    simp only [if_neg (show ¬p.topGrKr ≤ y by omega), if_neg (show ¬p.toptopGrKr ≤ y by omega)]
    split <;> split <;> omega
  · intro hy
    simp only [if_neg (show ¬p.toptopGrKr ≤ y by omega)]
    split <;> split <;> split <;> omega
  · split <;> split <;> split <;> split <;> omega

/-- 7. Universal 2026 Marginal Tax Ceiling Theorem (excluding kirkeskat & AM-bidrag):
    For EVERY Danish municipality (`kommuneBps ≤ 3256`, i.e., ≤ 32.56%; actual Danish rates
    are ~23%–26.5%) and EVERY income `y : Nat`:
    - Below 777.900 kr.: marginal tax ≤ 44,57% (`4457 bps`)
    - Below 2.592.700 kr.: marginal tax ≤ 52,07% (`5207 bps`)
    - Everywhere (`∀ y`): marginal tax ≤ 57,07% (`5707 bps`), strictly `< 100%` (no cliff!). -/
theorem marginalTaxRate_2026_bounds (kommuneBps : Nat) (hkom : kommuneBps ≤ 3256) (y : Nat) :
    (y < topskatGr2026 → marginalTaxRateBps (params2026 kommuneBps) y ≤ 4457) ∧
    (y < toptopskatGr2026 → marginalTaxRateBps (params2026 kommuneBps) y ≤ 5207) ∧
    marginalTaxRateBps (params2026 kommuneBps) y ≤ 5707 := by
  have hceil : (params2026 kommuneBps).bundBps + (params2026 kommuneBps).kommuneBps +
      effMellemPersBps (params2026 kommuneBps) ≤ 4457 := by
    apply effMellemPersBps_skatteloft
    change 1201 + kommuneBps ≤ 4457
    omega
  have ⟨g1, g2, g3⟩ := marginalTaxRate_bounds_general (params2026 kommuneBps) y
  have hb : (params2026 kommuneBps).bundBps = 1201 := rfl
  have hk : (params2026 kommuneBps).kommuneBps = kommuneBps := rfl
  have hki : (params2026 kommuneBps).kirkeBps = 0 := rfl
  have htp : (params2026 kommuneBps).topBps = 750 := rfl
  have htt : (params2026 kommuneBps).toptopBps = 500 := rfl
  have htg : (params2026 kommuneBps).topGrKr = topskatGr2026 := rfl
  have httg : (params2026 kommuneBps).toptopGrKr = toptopskatGr2026 := rfl
  refine ⟨?_, ?_, ?_⟩
  · intro hy
    have := g1 (by rw [htg]; exact hy)
    omega
  · intro hy
    have := g2 (by rw [httg]; exact hy)
    omega
  · omega

/-- 8. No Tax Cliff (Strict < 100% EMTR for Personskatteloven alone):
    Even with maximal kirkeskat (`≤ 200 bps = 2.00%`) and any `kommuneBps ≤ 3256`,
    earning 1 additional krone strictly increases after-tax income! -/
theorem personskat_no_cliff_2026 (kommuneBps kirkeBps : Nat)
    (hkom : kommuneBps ≤ 3256) (hkirke : kirkeBps ≤ 200) (y : Nat) :
    totalPersonalTax (params2026 kommuneBps kirkeBps) (y + 1) -
      totalPersonalTax (params2026 kommuneBps kirkeBps) y < 10000 := by
  rw [totalPersonalTax_step]
  have hceil : (params2026 kommuneBps kirkeBps).bundBps + (params2026 kommuneBps kirkeBps).kommuneBps +
      effMellemPersBps (params2026 kommuneBps kirkeBps) ≤ 4457 := by
    apply effMellemPersBps_skatteloft
    change 1201 + kommuneBps ≤ 4457
    omega
  have ⟨_, _, g3⟩ := marginalTaxRate_bounds_general (params2026 kommuneBps kirkeBps) y
  have hki : (params2026 kommuneBps kirkeBps).kirkeBps = kirkeBps := rfl
  have htp : (params2026 kommuneBps kirkeBps).topBps = 750 := rfl
  have htt : (params2026 kommuneBps kirkeBps).toptopBps = 500 := rfl
  omega

/-! ## Capital-Income Mellemskat (§ 7, stk. 4 & § 19, stk. 2) Theorems -/

/-- 9. Capital-income mellemskat is `0` whenever positive net capital income does not exceed
    `kapitalGrKr` (`55.000 kr.` in 2026). -/
theorem kapitalMellemskatNet_zero_of_le (p : TaxParams) (y k : Nat) (hk : k ≤ p.kapitalGrKr) :
    kapitalMellemskatNet p y k = 0 := by
  unfold kapitalMellemskatNet
  have h1 : k - p.kapitalGrKr = 0 := by omega
  simp [h1]

/-- 10. Capital-income mellemskat is monotone non-decreasing in positive net capital income `k`. -/
theorem kapitalMellemskatNet_mono_k (p : TaxParams) (y : Nat) {k1 k2 : Nat} (h : k1 ≤ k2) :
    kapitalMellemskatNet p y k1 ≤ kapitalMellemskatNet p y k2 := by
  unfold kapitalMellemskatNet
  have h1 : k1 - p.kapitalGrKr ≤ k2 - p.kapitalGrKr := Nat.sub_le_sub_right h _
  have h2 : (y + (k1 - p.kapitalGrKr)) - p.mellemGrKr ≤
            (y + (k2 - p.kapitalGrKr)) - p.mellemGrKr :=
    Nat.sub_le_sub_right (Nat.add_le_add_left h1 y) _
  have h3 : ((y + (k1 - p.kapitalGrKr)) - p.mellemGrKr) - (y - p.mellemGrKr) ≤
            ((y + (k2 - p.kapitalGrKr)) - p.mellemGrKr) - (y - p.mellemGrKr) :=
    Nat.sub_le_sub_right h2 _
  exact Nat.mul_le_mul_left (effMellemKapBps p) h3

/-- 11. Each extra krone of positive net capital income increases capital-income mellemskat
    by at most `effMellemKapBps p` (and is subject to the `42,00%` § 19, stk. 2 skatteloft). -/
theorem kapitalMellemskatNet_step_k_le (p : TaxParams) (y k : Nat) :
    kapitalMellemskatNet p y (k + 1) - kapitalMellemskatNet p y k ≤ effMellemKapBps p := by
  unfold kapitalMellemskatNet
  dsimp
  have hdiff : ((y + (k + 1 - p.kapitalGrKr)) - p.mellemGrKr) - (y - p.mellemGrKr) ≤
      (((y + (k - p.kapitalGrKr)) - p.mellemGrKr) - (y - p.mellemGrKr)) + 1 := by
    omega
  have hmul := Nat.mul_le_mul_left (effMellemKapBps p) hdiff
  rw [Nat.mul_add, Nat.mul_one] at hmul
  omega

/-- 12. 2026 Capital-Income Marginal Ceiling (`§ 19, stk. 2` = `42,00%` excl. kirkeskat):
    For any Danish municipality with `kommuneBps ≤ 2999` (`bund + kommune ≤ 42,00%`),
    total marginal tax on positive net capital income (`bundskat + kommuneskat + kapital-mellemskat`)
    never exceeds `42,00%` (`4200 bps`). -/
theorem totalCapitalMarginalRate_2026_le_4200 (kommuneBps : Nat) (hkom : kommuneBps ≤ 2999) :
    (params2026 kommuneBps).bundBps + (params2026 kommuneBps).kommuneBps +
      effMellemKapBps (params2026 kommuneBps) ≤ 4200 := by
  apply effMellemKapBps_skatteloft
  change 1201 + kommuneBps ≤ 4200
  omega

/-! ## Married Couples: Unused `Personfradrag` Spousal Transfer (`§ 10, stk. 2`) -/

/-- Exact combined personal-income tax for a cohabiting married couple (`samlevende ægtefæller`,
    same municipality & kirkeskat status `p`, zero capital income and zero `ligningsmæssige
    fradrag`) incorporating `personskattelovens § 10, stk. 2` (as renumbered by `A20230156430`
    § 1, nr. 2 from former `stk. 3`): any unused `personfradrag` of one spouse transfers to
    offset the other spouse's base taxes (`§ 9`), yielding exact combined base tax
    `(bund + kommune + kirke) * max(0, y1 + y2 - 2 * personfradrag)` while progressive brackets
    (`mellemskat`, `topskat`, `toptopskat`) remain strictly individual. -/
def marriedCouplePersonalTax (p : TaxParams) (y1 y2 : Nat) : Nat :=
  (p.bundBps + p.kommuneBps + p.kirkeBps) * ((y1 + y2) - 2 * p.personfradragKr) +
  mellemskatNet p y1 + topskat p y1 + toptopskat p y1 +
  mellemskatNet p y2 + topskat p y2 + toptopskat p y2

/-- Exact 1-krone marginal household tax on spouse 1's personal income `y1` under `§ 10, stk. 2`. -/
def marriedCoupleMarginalLeftBps (p : TaxParams) (y1 y2 : Nat) : Nat :=
  (if 2 * p.personfradragKr ≤ y1 + y2 then p.bundBps + p.kommuneBps + p.kirkeBps else 0) +
  (if p.mellemGrKr ≤ y1 then effMellemPersBps p else 0) +
  (if p.topGrKr ≤ y1 then p.topBps else 0) +
  (if p.toptopGrKr ≤ y1 then p.toptopBps else 0)

/-- 13. Marriage never increases personal-income tax under `§ 10, stk. 2` spousal transfer. -/
theorem marriedCoupleTax_le_unmarried (p : TaxParams) (y1 y2 : Nat) :
    marriedCouplePersonalTax p y1 y2 ≤ totalPersonalTax p y1 + totalPersonalTax p y2 := by
  unfold marriedCouplePersonalTax totalPersonalTax baseTaxNet
  have hsub : (y1 + y2) - 2 * p.personfradragKr ≤
      (y1 - p.personfradragKr) + (y2 - p.personfradragKr) := by omega
  have hmul := Nat.mul_le_mul_left (p.bundBps + p.kommuneBps + p.kirkeBps) hsub
  rw [Nat.mul_add] at hmul
  omega

/-- 14. When both spouses exhaust their own `personfradrag`, married and unmarried tax coincide. -/
theorem marriedCoupleTax_eq_unmarried_of_both_ge (p : TaxParams) {y1 y2 : Nat}
    (h1 : p.personfradragKr ≤ y1) (h2 : p.personfradragKr ≤ y2) :
    marriedCouplePersonalTax p y1 y2 = totalPersonalTax p y1 + totalPersonalTax p y2 := by
  unfold marriedCouplePersonalTax totalPersonalTax baseTaxNet
  have hsub : (y1 + y2) - 2 * p.personfradragKr =
      (y1 - p.personfradragKr) + (y2 - p.personfradragKr) := by omega
  rw [hsub, Nat.mul_add]
  omega

/-- 15. Exact 1-krone step identity for a married couple when spouse 1 earns `+1 kr.`. -/
theorem marriedCoupleTax_step_left (p : TaxParams) (y1 y2 : Nat) :
    marriedCouplePersonalTax p (y1 + 1) y2 =
      marriedCouplePersonalTax p y1 y2 + marriedCoupleMarginalLeftBps p y1 y2 := by
  unfold marriedCouplePersonalTax mellemskatNet topskat toptopskat marriedCoupleMarginalLeftBps
  have hadd : y1 + 1 + y2 = (y1 + y2) + 1 := by omega
  rw [hadd,
      bracket_step _ (y1 + y2) (2 * p.personfradragKr),
      bracket_step _ y1 p.mellemGrKr,
      bracket_step _ y1 p.topGrKr,
      bracket_step _ y1 p.toptopGrKr]
  omega

/-- 16. Secondary-Earner First-Krone Tax Wedge (`§ 10, stk. 2`):
    When spouse 1 earns below `personfradragKr` (e.g., `y1 = 0`, where a single person pays `0%`
    marginal tax) while the couple's combined income is at least `2 * personfradragKr`
    (`≥ 108.200 kr.` in 2026), spouse 1's VERY FIRST KRONE incurs the full base marginal tax
    `bundBps + kommuneBps + kirkeBps` (`37,01%` at 25% kommuneskat) because each krone earned
    reduces the unused `personfradrag` transferred to spouse 2 krone-for-krone! -/
theorem marriedCoupleTax_secondary_earner_first_krone (p : TaxParams) {y1 y2 : Nat}
    (h1 : y1 < p.personfradragKr) (hsum : 2 * p.personfradragKr ≤ y1 + y2) :
    marriedCouplePersonalTax p (y1 + 1) y2 - marriedCouplePersonalTax p y1 y2 =
      p.bundBps + p.kommuneBps + p.kirkeBps := by
  have ⟨ho1, ho2, ho3⟩ := p.h_order
  rw [marriedCoupleTax_step_left]
  unfold marriedCoupleMarginalLeftBps
  simp only [if_pos hsum,
             if_neg (show ¬p.mellemGrKr ≤ y1 by omega),
             if_neg (show ¬p.topGrKr ≤ y1 by omega),
             if_neg (show ¬p.toptopGrKr ≤ y1 by omega)]
  omega

end DkRules.Personskat
