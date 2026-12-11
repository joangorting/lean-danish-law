/-!
# Lov om individuel boligstøtte — Exact Formalization & Statutory Cliff Proofs in Core Lean 4

Pure Core Lean 4 (zero Mathlib, zero floats, zero `sorry`, zero `native_decide`).

Verbatim statutory basis:
- `A20250099529` (`LBKH /eli/lta/2025/995`): Bekendtgørelse af lov om individuel boligstøtte
  (2003-niveau statutory base amounts per `§ 72, stk. 4`).
- `C20260933660` (`VEJ /eli/retsinfo/2026/9336`, *Vejledning om regulering pr. 1. januar 2026
  af satser på Beskæftigelsesministeriets område*, TABEL 1 & TABEL 2): Official 2026 regulated
  parameters for *boligydelse* (satsreguleret per `§ 72, stk. 2`) and *boligsikring* (CPI t−2
  regulated per `§ 72, stk. 2`).

Key verbatim provisions formalized:
- `§ 12, stk. 2`: Area cap `65 m² + 20 m² * (persons - 1)`.
- `§ 14, stk. 1`: Annual rent cap (`62.600 kr.` 2003-base; `95.500 kr.` boligsikring 2026;
  `113.000 kr.` boligydelse 2026), increased by `+5%/+10%/+15%/+20%` for `1/2/3/4+` children.
- `§ 21, stk. 1–2` (*Boligydelse* — pensioners):
  `75% * rent + supplement - 22,5% * max(0, inc - incGr)`, subject to minimum own payment
  `max(11% * inc, minOwnPay)`.
- `§ 22, stk. 1–3` (*Boligsikring* — non-pensioner tenants):
  `60% * rent - 18% * max(0, inc - incGr)`, subject to minimum own payment `minOwnPay`,
  special under-30 couple child increment (`§ 22, stk. 1, 3. pkt.`), and `15% * rent` cap for
  non-exempt childless households (`§ 22, stk. 3, nr. 1–4`).
- `§ 23, stk. 1`: Maximum annual housing benefit (`+25%` if `≥ 4` children).
- `§ 24`: Annual krone amount divisible by `12` — parameterized over `Round12Mode` (`nearest`
  default per Danish administrative practice & `§ 72, stk. 3`, plus `floor` and `ceil`).
- `§ 33, stk. 1` (**STATUTORY CLIFF / BAGATELGRÆNSE**): No grant is paid if the computed annual
  subsidy is `< minPayoutKr` (`2.424 kr.` 2003-base; `3.696 kr.` boligsikring 2026; `4.380 kr.`
  boligydelse 2026).
-/

namespace DkRules.Boligstoette

/-- Parameter bundle for **Boligsikring** (§ 22, CPI-regulated under `§ 72, stk. 2`).
    Separated from `BoligydelseParams` because under `§ 72, stk. 2`, `maxRentBaseKr`,
    `maxBenefitBaseKr`, and `minPayoutKr` diverge for every year after 2003. -/
structure BoligsikringParams where
  maxRentBaseKr    : Nat  -- § 14, stk. 1 / § 72, stk. 1, nr. 6
  incGrBaseKr      : Nat  -- § 22, stk. 1, 1. pkt. / § 72, stk. 1, nr. 12
  childStepKr      : Nat  -- § 22, stk. 1, 2.–3. pkt. / § 72, stk. 1, nr. 13
  minOwnPayKr      : Nat  -- § 22, stk. 2 / § 72, stk. 1, nr. 14
  maxBenefitBaseKr : Nat  -- § 23, stk. 1 / § 72, stk. 1, nr. 15
  minPayoutKr      : Nat  -- § 33, stk. 1 / § 72, stk. 1, nr. 18
  deriving Repr

/-- Parameter bundle for **Boligydelse** (§ 21, pensioners, satsreguleret under `§ 72, stk. 2`). -/
structure BoligydelseParams where
  maxRentBaseKr    : Nat  -- § 14, stk. 1 / § 72, stk. 1, nr. 6
  supplementKr     : Nat  -- § 21, stk. 1 / § 72, stk. 1, nr. 8
  incGrBaseKr      : Nat  -- § 21, stk. 1, 1. pkt. / § 72, stk. 1, nr. 9
  childStepKr      : Nat  -- § 21, stk. 1, 2. pkt. / § 72, stk. 1, nr. 10
  minOwnPayKr      : Nat  -- § 21, stk. 2 / § 72, stk. 1, nr. 11
  maxBenefitBaseKr : Nat  -- § 23, stk. 1 / § 72, stk. 1, nr. 15
  minPayoutKr      : Nat  -- § 33, stk. 1 / § 72, stk. 1, nr. 18
  deriving Repr

/-- Verbatim 2003-niveau statutory base parameters for Boligsikring (`A20250099529`, `§ 72, stk. 4`). -/
def boligsikringParams2003Base : BoligsikringParams where
  maxRentBaseKr    :=  62600
  incGrBaseKr      := 111600
  childStepKr      :=  29400
  minOwnPayKr      :=  18800
  maxBenefitBaseKr :=  33036
  minPayoutKr      :=   2424

/-- Verbatim 2003-niveau statutory base parameters for Boligydelse (`A20250099529`, `§ 72, stk. 4`). -/
def boligydelseParams2003Base : BoligydelseParams where
  maxRentBaseKr    :=  62600
  supplementKr     :=   4700
  incGrBaseKr      := 111600
  childStepKr      :=  29400
  minOwnPayKr      :=  11800
  maxBenefitBaseKr :=  33036
  minPayoutKr      :=   2424

/-- Official **2026** CPI-regulated Boligsikring parameters verbatim from `C20260933660`
    (`VEJ nr. 9336 af 24/03/2026`, TABEL 2: Individuel boligstøtte – boligsikring). -/
def boligsikringParams2026 : BoligsikringParams where
  maxRentBaseKr    :=  95500  -- TABEL 2, pkt. 6 (§ 14, stk. 1)
  incGrBaseKr      := 170300  -- TABEL 2, pkt. 8 (§ 22, stk. 1, 1. pkt.)
  childStepKr      :=  44900  -- TABEL 2, pkt. 9 (§ 22, stk. 1, 2. pkt.)
  minOwnPayKr      :=  28700  -- TABEL 2, pkt. 10 (§ 22, stk. 2)
  maxBenefitBaseKr :=  50412  -- TABEL 2, pkt. 11 (§ 23, stk. 1)
  minPayoutKr      :=   3696  -- TABEL 2, pkt. 14 (§§ 33 og 34)

/-- Official **2026** satsregulerede Boligydelse parameters verbatim from `C20260933660`
    (`VEJ nr. 9336 af 24/03/2026`, TABEL 1: Individuel boligstøtte – boligydelse). -/
def boligydelseParams2026 : BoligydelseParams where
  maxRentBaseKr    := 113000  -- TABEL 1, pkt. 6 (§ 14, stk. 1)
  supplementKr     :=   8500  -- TABEL 1, pkt. 8 (§ 21, stk. 1)
  incGrBaseKr      := 201400  -- TABEL 1, pkt. 9 (§ 21, stk. 1, 1. pkt.)
  childStepKr      :=  53100  -- TABEL 1, pkt. 10 (§ 21, stk. 1, 2. pkt.)
  minOwnPayKr      :=  21300  -- TABEL 1, pkt. 11 (§ 21, stk. 2)
  maxBenefitBaseKr :=  59628  -- TABEL 1, pkt. 12 (§ 23, stk. 1)
  minPayoutKr      :=   4380  -- TABEL 1, pkt. 15 (§§ 33 og 34)

/-- § 12, stk. 2: Maximum eligible gross floor area (`65 m²` for 1 person, `+20 m²` per extra person). -/
def areaLimitSqm (persons : Nat) : Nat :=
  if persons = 0 then 0 else 65 + 20 * (persons - 1)

/-- § 12, stk. 2: Area-reduced annual rent (exact integer floor). -/
def areaAdjustedRentKr (annualRentKr areaSqm persons : Nat) : Nat :=
  if areaSqm = 0 then 0
  else if areaSqm ≤ areaLimitSqm persons then annualRentKr
  else (annualRentKr * areaLimitSqm persons) / areaSqm

/-- § 14, stk. 1: Maximum annual rent cap (`+5%` per child up to 4 children = `+20%`). -/
def maxEligibleRentKr (maxRentBaseKr children : Nat) : Nat :=
  (maxRentBaseKr * (100 + 5 * min children 4)) / 100

/-- Eligible annual rent after both § 12 area cap and § 14 rent cap. -/
def eligibleRentKr (maxRentBaseKr annualRentKr areaSqm persons children : Nat) : Nat :=
  min (areaAdjustedRentKr annualRentKr areaSqm persons) (maxEligibleRentKr maxRentBaseKr children)

/-- § 21, stk. 1: Boligydelse income threshold (`+childStep` for children 2, 3, and 4). -/
def ydelseIncomeThresholdKr (bp : BoligydelseParams) (children : Nat) : Nat :=
  bp.incGrBaseKr + bp.childStepKr * (min children 4 - 1)

/-- § 22, stk. 1, 1.–3. pkt.: Boligsikring income threshold.
    - Standard (`bothAdultsUnder30 = false`): `+childStep` for each child beyond the 1st up to 4
      children (`2. pkt.`).
    - Two adult household members both under age 30 (`bothAdultsUnder30 = true`): `+childStep`
      for each child from the **1st** child up to 3 children (`3. pkt.`). -/
def sikringIncomeThresholdKr (bp : BoligsikringParams) (children : Nat)
    (bothAdultsUnder30 : Bool := false) : Nat :=
  if bothAdultsUnder30 then
    bp.incGrBaseKr + bp.childStepKr * min children 3
  else
    bp.incGrBaseKr + bp.childStepKr * (min children 4 - 1)

/-- § 23, stk. 1: Maximum annual housing benefit (`+25%` if `children ≥ 4`). -/
def maxAnnualBenefitKr (maxBenefitBaseKr children : Nat) : Nat :=
  if 4 ≤ children then (maxBenefitBaseKr * 125) / 100 else maxBenefitBaseKr

/-- Pre-cliff Boligsikring (§ 22 + § 23) in exact `1/10_000 kr.` units, given eligible rent
    `rentKr`, number of `children`, household income `incKr` (§ 8), optional `bothAdultsUnder30`
    (`§ 22, stk. 1, 3. pkt.`), and optional `exemptChildlessCap` (`§ 22, stk. 3, nr. 1–4`). -/
def boligsikringPreCliffExact (bp : BoligsikringParams) (rentKr children incKr : Nat)
    (bothAdultsUnder30 : Bool := false) (exemptChildlessCap : Bool := false) : Nat :=
  let incGr := sikringIncomeThresholdKr bp children bothAdultsUnder30
  let raw := (6000 * rentKr) - (1800 * (incKr - incGr))
  let minOwn := 10000 * (rentKr - bp.minOwnPayKr)
  let childlessCap := if children = 0 && !exemptChildlessCap then 1500 * rentKr else 10000 * rentKr
  let maxCap := 10000 * maxAnnualBenefitKr bp.maxBenefitBaseKr children
  min (min raw minOwn) (min childlessCap maxCap)

/-- Pre-cliff Boligydelse (§ 21 + § 23, pensioners) in exact `1/10_000 kr.` units, given
    eligible rent `rentKr`, number of `children`, and household income `incKr` (§ 8). -/
def boligydelsePreCliffExact (bp : BoligydelseParams) (rentKr children incKr : Nat) : Nat :=
  let incGr := ydelseIncomeThresholdKr bp children
  let raw := (7500 * rentKr + 10000 * bp.supplementKr) - (2250 * (incKr - incGr))
  let minOwn := (10000 * rentKr) - max (1100 * incKr) (10000 * bp.minOwnPayKr)
  let maxCap := 10000 * maxAnnualBenefitKr bp.maxBenefitBaseKr children
  min (min raw minOwn) maxCap

/-- § 24 rounding direction to multiples of 12 kr. (`12 kr. = 120.000` ten-thousandths).
    `§ 24` requires divisibility by 12 without specifying floor vs. nearest; Danish administrative
    practice (*Vejledning om individuel boligstøtte*, mirroring `§ 72, stk. 3`) uses `nearest`. -/
inductive Round12Mode where
  | nearest  -- Half-up to nearest multiple of 12 kr. (Danish administrative practice)
  | floor    -- Floor to multiple of 12 kr.
  | ceil     -- Ceiling to multiple of 12 kr.
  deriving Repr, DecidableEq

/-- § 24: Convert exact `1/10_000 kr.` amount to whole annual kroner divisible by `12`. -/
def round12Kr (mode : Round12Mode) (exactTenThousandths : Nat) : Nat :=
  match mode with
  | .nearest => ((exactTenThousandths + 60000) / 120000) * 12
  | .floor   => (exactTenThousandths / 120000) * 12
  | .ceil    => ((exactTenThousandths + 119999) / 120000) * 12

/-- § 33, stk. 1 (Bagatelgrænse): If computed annual subsidy is strictly below `minPayoutKr`,
    disbursed grant drops discontinuously to `0`. -/
def applySection33Kr (minPayoutKr roundedKr : Nat) : Nat :=
  if roundedKr < minPayoutKr then 0 else roundedKr

/-- Final statutory annual Boligsikring payout in whole kroner (§ 22 + § 23 + § 24 + § 33). -/
def boligsikringFinalKr (bp : BoligsikringParams) (rentKr children incKr : Nat)
    (mode : Round12Mode := .nearest)
    (bothAdultsUnder30 : Bool := false)
    (exemptChildlessCap : Bool := false) : Nat :=
  applySection33Kr bp.minPayoutKr
    (round12Kr mode (boligsikringPreCliffExact bp rentKr children incKr bothAdultsUnder30 exemptChildlessCap))

/-- Final statutory annual Boligydelse payout in whole kroner (§ 21 + § 23 + § 24 + § 33). -/
def boligydelseFinalKr (bp : BoligydelseParams) (rentKr children incKr : Nat)
    (mode : Round12Mode := .nearest) : Nat :=
  applySection33Kr bp.minPayoutKr
    (round12Kr mode (boligydelsePreCliffExact bp rentKr children incKr))

/-! ## Core Formal Theorems (0 sorry, 0 native_decide) -/

/-- 1. Exact comparison of `§ 22, stk. 1, 3. pkt.` (under-30 couple) vs. standard threshold:
    - For `children ∈ {1, 2, 3}`, under-30 couples receive `+1 * childStepKr` higher threshold.
    - For `children = 0` or `children ≥ 4`, the two thresholds coincide identically. -/
theorem sikringIncomeThreshold_under30_comparison (bp : BoligsikringParams) (children : Nat) :
    ((1 ≤ children ∧ children ≤ 3) →
      sikringIncomeThresholdKr bp children true =
        sikringIncomeThresholdKr bp children false + bp.childStepKr) ∧
    ((children = 0 ∨ 4 ≤ children) →
      sikringIncomeThresholdKr bp children true =
        sikringIncomeThresholdKr bp children false) := by
  unfold sikringIncomeThresholdKr
  simp only [↓reduceIte, Bool.false_eq_true]
  refine ⟨?_, ?_⟩
  · intro ⟨h1, h2⟩
    have hm1 : min children 3 = children := by omega
    have hm2 : min children 4 = children := by omega
    rw [hm1, hm2]
    have hmul : bp.childStepKr * children = bp.childStepKr * (children - 1) + bp.childStepKr := by
      have hsucc : children = (children - 1) + 1 := by omega
      calc bp.childStepKr * children
          = bp.childStepKr * ((children - 1) + 1) := by rw [← hsucc]
        _ = bp.childStepKr * (children - 1) + bp.childStepKr := by rw [Nat.mul_add, Nat.mul_one]
    omega
  · intro h
    rcases h with rfl | h4
    · simp
    · have hm1 : min children 3 = 3 := by omega
      have hm2 : min children 4 = 4 := by omega
      rw [hm1, hm2]

/-- 2. Boundedness: Pre-cliff payouts never exceed the § 23 statutory maximum. -/
theorem boligsikringPreCliff_le_max (bp : BoligsikringParams) (rentKr children incKr : Nat)
    (u30 exempt : Bool) :
    boligsikringPreCliffExact bp rentKr children incKr u30 exempt ≤
      10000 * maxAnnualBenefitKr bp.maxBenefitBaseKr children := by
  unfold boligsikringPreCliffExact
  dsimp
  omega

theorem boligydelsePreCliff_le_max (bp : BoligydelseParams) (rentKr children incKr : Nat) :
    boligydelsePreCliffExact bp rentKr children incKr ≤
      10000 * maxAnnualBenefitKr bp.maxBenefitBaseKr children := by
  unfold boligydelsePreCliffExact
  dsimp
  omega

/-- 3. Divisibility by 12 (`§ 24`): Holds for EVERY rounding mode (`nearest`, `floor`, `ceil`). -/
theorem round12_dvd_12 (mode : Round12Mode) (x : Nat) : 12 ∣ round12Kr mode x := by
  cases mode <;> exact Nat.dvd_mul_left 12 _

theorem boligsikringFinal_dvd_12 (bp : BoligsikringParams) (rentKr children incKr : Nat)
    (mode : Round12Mode) (u30 exempt : Bool) :
    12 ∣ boligsikringFinalKr bp rentKr children incKr mode u30 exempt := by
  unfold boligsikringFinalKr applySection33Kr
  split
  · exact Nat.dvd_zero 12
  · exact round12_dvd_12 mode _

theorem boligydelseFinal_dvd_12 (bp : BoligydelseParams) (rentKr children incKr : Nat)
    (mode : Round12Mode) :
    12 ∣ boligydelseFinalKr bp rentKr children incKr mode := by
  unfold boligydelseFinalKr applySection33Kr
  split
  · exact Nat.dvd_zero 12
  · exact round12_dvd_12 mode _

/-- 4. Global Antitonicity (Pre-Cliff & Final, across ALL rounding modes):
    Higher household income NEVER increases Boligsikring or Boligydelse. -/
theorem boligsikringPreCliff_antitone (bp : BoligsikringParams) (rentKr children : Nat)
    (u30 exempt : Bool) {y1 y2 : Nat} (h : y1 ≤ y2) :
    boligsikringPreCliffExact bp rentKr children y2 u30 exempt ≤
      boligsikringPreCliffExact bp rentKr children y1 u30 exempt := by
  unfold boligsikringPreCliffExact
  dsimp
  have hsub : y1 - sikringIncomeThresholdKr bp children u30 ≤
              y2 - sikringIncomeThresholdKr bp children u30 :=
    Nat.sub_le_sub_right h _
  have hmul := Nat.mul_le_mul_left 1800 hsub
  omega

theorem boligydelsePreCliff_antitone (bp : BoligydelseParams) (rentKr children : Nat)
    {y1 y2 : Nat} (h : y1 ≤ y2) :
    boligydelsePreCliffExact bp rentKr children y2 ≤
      boligydelsePreCliffExact bp rentKr children y1 := by
  unfold boligydelsePreCliffExact
  dsimp
  have hsub : y1 - ydelseIncomeThresholdKr bp children ≤
              y2 - ydelseIncomeThresholdKr bp children :=
    Nat.sub_le_sub_right h _
  have hmul1 := Nat.mul_le_mul_left 2250 hsub
  have hmul2 := Nat.mul_le_mul_left 1100 h
  omega

theorem round12_mono (mode : Round12Mode) {a b : Nat} (h : a ≤ b) :
    round12Kr mode a ≤ round12Kr mode b := by
  cases mode
  · unfold round12Kr
    exact Nat.mul_le_mul_right 12 (Nat.div_le_div_right (by omega))
  · unfold round12Kr
    exact Nat.mul_le_mul_right 12 (Nat.div_le_div_right h)
  · unfold round12Kr
    exact Nat.mul_le_mul_right 12 (Nat.div_le_div_right (by omega))

theorem applySection33_mono (m : Nat) {a b : Nat} (h : a ≤ b) :
    applySection33Kr m a ≤ applySection33Kr m b := by
  unfold applySection33Kr
  split <;> split <;> omega

theorem boligsikringFinal_antitone (bp : BoligsikringParams) (rentKr children : Nat)
    (mode : Round12Mode) (u30 exempt : Bool) {y1 y2 : Nat} (h : y1 ≤ y2) :
    boligsikringFinalKr bp rentKr children y2 mode u30 exempt ≤
      boligsikringFinalKr bp rentKr children y1 mode u30 exempt := by
  unfold boligsikringFinalKr
  exact applySection33_mono _ (round12_mono mode (boligsikringPreCliff_antitone bp rentKr children u30 exempt h))

theorem boligydelseFinal_antitone (bp : BoligydelseParams) (rentKr children : Nat)
    (mode : Round12Mode) {y1 y2 : Nat} (h : y1 ≤ y2) :
    boligydelseFinalKr bp rentKr children y2 mode ≤
      boligydelseFinalKr bp rentKr children y1 mode := by
  unfold boligydelseFinalKr
  exact applySection33_mono _ (round12_mono mode (boligydelsePreCliff_antitone bp rentKr children h))

/-- 5. Pre-Cliff Marginal Phase-Out Bounds:
    Before § 24/§ 33 discretization & cutoff:
    - Boligsikring marginal phase-out is globally bounded by `18,00%` (`1800 bps`).
    - Boligydelse marginal phase-out is globally bounded by `22,50%` (`2250 bps`). -/
theorem boligsikringPreCliff_marginal_le_1800 (bp : BoligsikringParams)
    (rentKr children y : Nat) (u30 exempt : Bool) :
    boligsikringPreCliffExact bp rentKr children y u30 exempt -
      boligsikringPreCliffExact bp rentKr children (y + 1) u30 exempt ≤ 1800 := by
  unfold boligsikringPreCliffExact
  dsimp
  omega

theorem boligydelsePreCliff_marginal_le_2250 (bp : BoligydelseParams)
    (rentKr children y : Nat) :
    boligydelsePreCliffExact bp rentKr children y -
      boligydelsePreCliffExact bp rentKr children (y + 1) ≤ 2250 := by
  unfold boligydelsePreCliffExact
  dsimp
  omega

/-! ## 6. Universal Rounding-Agnostic & Parameter-General Cliff Existence Theorems -/

/-- Helper lemma: any function `g : Nat → Nat` whose nonzero values are all `≥ m` and which
    transitions from `g y₀ ≥ m` to `g y₁ = 0` over `[y₀, y₁]` MUST have an exact 1-krone step
    `y ∈ [y₀, y₁)` where `g y ≥ m` and `g (y + 1) = 0`. -/
theorem exists_section33_cliff_step (g : Nat → Nat) (m : Nat)
    (hgap : ∀ y, g y = 0 ∨ m ≤ g y) (hm : 0 < m)
    {y0 y1 : Nat} (hle : y0 ≤ y1) (hstart : m ≤ g y0) (hend : g y1 = 0) :
    ∃ y, y0 ≤ y ∧ y < y1 ∧ m ≤ g y ∧ g (y + 1) = 0 := by
  suffices ∀ d y0, m ≤ g y0 → g (y0 + d) = 0 →
      ∃ y, y0 ≤ y ∧ y < y0 + d ∧ m ≤ g y ∧ g (y + 1) = 0 by
    have h := this (y1 - y0) y0 hstart (by rw [Nat.add_sub_cancel' hle]; exact hend)
    rcases h with ⟨y, h1, h2, h3, h4⟩
    exact ⟨y, h1, by omega, h3, h4⟩
  intro d
  induction d with
  | zero =>
    intro y0 hs he
    simp only [Nat.add_zero] at he
    omega
  | succ k ih =>
    intro y0 hs he
    rcases hgap (y0 + 1) with hzero | hge
    · exact ⟨y0, Nat.le_refl y0, by omega, hs, hzero⟩
    · have he' : g ((y0 + 1) + k) = 0 := by
        have : (y0 + 1) + k = y0 + (k + 1) := by omega
        rw [this]; exact he
      rcases ih (y0 + 1) hge he' with ⟨y, h1, h2, h3, h4⟩
      exact ⟨y, by omega, by omega, h3, h4⟩

/-- Universal, **Rounding-Agnostic & Year-General** `§ 33` Cliff Existence Theorem:
    For **EVERY** `§ 72`-regulated parameter year (`minPayoutKr > 0`) and **EVERY** rounding
    rule `round : Nat → Nat` (`nearest`, `floor`, `ceil`, or any other function), if a household
    qualifies at `y0` (`final(y0) ≥ minPayoutKr`) and exhausts eligibility at `y1` (`final(y1) = 0`),
    there GUARANTEED exists a 1-krone income step `y → y + 1` where annual boligstøtte drops
    discontinuously by **at least `minPayoutKr`** (e.g., `≥ 3.696 kr.` in 2026 boligsikring,
    `≥ 4.380 kr.` in 2026 boligydelse)! -/
theorem section33_cliff_exists_any_rounding (f : Nat → Nat) (minPayoutKr : Nat)
    (hm : 0 < minPayoutKr) {y0 y1 : Nat} (hle : y0 ≤ y1)
    (hstart : minPayoutKr ≤ applySection33Kr minPayoutKr (f y0))
    (hend : applySection33Kr minPayoutKr (f y1) = 0) :
    ∃ y, y0 ≤ y ∧ y < y1 ∧
      applySection33Kr minPayoutKr (f y) - applySection33Kr minPayoutKr (f (y + 1)) ≥ minPayoutKr := by
  have hgap : ∀ y, applySection33Kr minPayoutKr (f y) = 0 ∨
      minPayoutKr ≤ applySection33Kr minPayoutKr (f y) := by
    intro y
    unfold applySection33Kr
    split
    · exact Or.inl rfl
    · exact Or.inr (by omega)
  rcases exists_section33_cliff_step (fun y => applySection33Kr minPayoutKr (f y))
      minPayoutKr hgap hm hle hstart hend with ⟨y, h1, h2, h3, h4⟩
  exact ⟨y, h1, h2, by omega⟩

/-- Universal, **Rounding-Agnostic** `§ 24` 12-kr. Mini-Cliff Existence Theorem:
    For ANY mod-12 discretized schedule `r : Nat → Nat` (`∀ y, 12 ∣ r y`), if `r y1 < r y0`
    for `y0 ≤ y1`, then there MUST exist a 1-krone income step `y ∈ [y0, y1)` where `r` drops
    by **at least `12 kr.`** (`≥ 1.200%` marginal benefit drop)! -/
theorem exists_mod12_minicliff_step (r : Nat → Nat) (hdvd : ∀ y, 12 ∣ r y)
    {y0 y1 : Nat} (hle : y0 ≤ y1) (hdrop : r y1 < r y0) :
    ∃ y, y0 ≤ y ∧ y < y1 ∧ r (y + 1) + 12 ≤ r y := by
  suffices ∀ d y0, r (y0 + d) < r y0 →
      ∃ y, y0 ≤ y ∧ y < y0 + d ∧ r (y + 1) + 12 ≤ r y by
    have h := this (y1 - y0) y0 (by rw [Nat.add_sub_cancel' hle]; exact hdrop)
    rcases h with ⟨y, h1, h2, h3⟩
    exact ⟨y, h1, by omega, h3⟩
  intro d
  induction d with
  | zero =>
    intro y0 hlt
    simp only [Nat.add_zero] at hlt
    omega
  | succ k ih =>
    intro y0 hlt
    by_cases hstep : r (y0 + 1) < r y0
    · rcases hdvd y0 with ⟨a, ha⟩
      rcases hdvd (y0 + 1) with ⟨b, hb⟩
      exact ⟨y0, Nat.le_refl y0, by omega, by omega⟩
    · have hlt' : r ((y0 + 1) + k) < r (y0 + 1) := by
        have : (y0 + 1) + k = y0 + (k + 1) := by omega
        rw [this]; omega
      rcases ih (y0 + 1) hlt' with ⟨y, h1, h2, h3⟩
      exact ⟨y, by omega, by omega, h3⟩

/-! ## 7. 2026 Official Exhaustion Theorems (Cross-Statute Non-Overlap!) -/

/-- 2026 Boligsikring Universal Exhaustion Theorem (`VEJ 2026/9336`, TABEL 2):
    For **EVERY** legally eligible rent (`rentKr ≤ maxEligibleRentKr 95500 children`),
    **EVERY** number of children, **EVERY** age status (`bothAdultsUnder30`), and **EVERY**
    childless-cap exemption, 2026 Boligsikring is **identically `0`** for all household incomes
    `incKr ≥ 687.000 kr.`!
    Crucial cross-statute consequence: in 2026, Boligsikring **NEVER overlaps** `topskat`
    (`777.900 kr.`), `børne- og ungeydelse` phase-out (`961.100 kr.`), or `toptopskat` (`2.592.700 kr.`). -/
theorem boligsikring2026_zero_of_ge_687000 (rentKr children incKr : Nat)
    (u30 exempt : Bool)
    (hrent : rentKr ≤ maxEligibleRentKr boligsikringParams2026.maxRentBaseKr children)
    (hinc : 687000 ≤ incKr) :
    boligsikringPreCliffExact boligsikringParams2026 rentKr children incKr u30 exempt = 0 := by
  have hmaxRent : maxEligibleRentKr boligsikringParams2026.maxRentBaseKr children ≤ 114600 := by
    unfold maxEligibleRentKr boligsikringParams2026
    dsimp
    omega
  have hmaxIncGr : sikringIncomeThresholdKr boligsikringParams2026 children u30 ≤ 305000 := by
    unfold sikringIncomeThresholdKr boligsikringParams2026
    cases u30 <;> dsimp <;> omega
  unfold boligsikringPreCliffExact
  dsimp
  omega

/-- 2026 Boligydelse Universal Exhaustion Theorem (`VEJ 2026/9336`, TABEL 1):
    For **EVERY** legally eligible rent (`rentKr ≤ maxEligibleRentKr 113000 children`) and
    **EVERY** number of children, 2026 Boligydelse is **identically `0`** for all household
    incomes `incKr ≥ 850.478 kr.`!
    Crucial cross-statute consequence: in 2026, Boligydelse **NEVER overlaps** `børne- og
    ungeydelse` phase-out (`961.100 kr.`) or `toptopskat` (`2.592.700 kr.`). -/
theorem boligydelse2026_zero_of_ge_850478 (rentKr children incKr : Nat)
    (hrent : rentKr ≤ maxEligibleRentKr boligydelseParams2026.maxRentBaseKr children)
    (hinc : 850478 ≤ incKr) :
    boligydelsePreCliffExact boligydelseParams2026 rentKr children incKr = 0 := by
  have hmaxRent : maxEligibleRentKr boligydelseParams2026.maxRentBaseKr children ≤ 135600 := by
    unfold maxEligibleRentKr boligydelseParams2026
    dsimp
    omega
  have hmaxIncGr : ydelseIncomeThresholdKr boligydelseParams2026 children ≤ 360700 := by
    unfold ydelseIncomeThresholdKr boligydelseParams2026
    dsimp
    omega
  have hsupp : boligydelseParams2026.supplementKr = 8500 := rfl
  unfold boligydelsePreCliffExact
  dsimp
  omega

/-! ## 8. Concrete Verified Cliff Witnesses (2026 Official & 2003 Base, Nearest-12 Practice) -/

/-- Official **2026** Boligsikring `§ 33` Cliff Witness (`VEJ 2026/9336` TABEL 2, `nearest`-12):
    1 child, eligible rent `85.000 kr.` (within `100.275 kr.` 2026 cap):
    At `433.133 kr.`, exact pre-cliff is `3.690,06 kr.` (strictly above `3.690,00` midpoint → `3.696 kr.`);
    at `433.134 kr.`, exact pre-cliff is `3.689,88 kr.` (strictly below midpoint → `3.684 < 3.696` → `0 kr.`)! -/
theorem boligsikring2026_section33_cliff_nearest :
    85000 ≤ maxEligibleRentKr boligsikringParams2026.maxRentBaseKr 1 ∧
    boligsikringFinalKr boligsikringParams2026 85000 1 433133 .nearest = 3696 ∧
    boligsikringFinalKr boligsikringParams2026 85000 1 433134 .nearest = 0 := by
  decide

/-- Official **2026** Boligydelse `§ 33` Cliff Witness (`VEJ 2026/9336` TABEL 1, `nearest`-12):
    Pensioner, 0 children, eligible rent `96.000 kr.` (within `113.000 kr.` 2026 cap):
    At `539.737 kr.`, exact pre-cliff is `4.374,175 kr.` (strictly above `4.374,00` midpoint → `4.380 kr.`);
    at `539.738 kr.`, exact pre-cliff is `4.373,950 kr.` (strictly below midpoint → `4.368 < 4.380` → `0 kr.`)! -/
theorem boligydelse2026_section33_cliff_nearest :
    96000 ≤ maxEligibleRentKr boligydelseParams2026.maxRentBaseKr 0 ∧
    boligydelseFinalKr boligydelseParams2026 96000 0 539737 .nearest = 4380 ∧
    boligydelseFinalKr boligydelseParams2026 96000 0 539738 .nearest = 0 := by
  decide

/-- Verbatim 2003-niveau Base Boligsikring `§ 33` Cliff Witness (`nearest`-12):
    `298.166 → 298.167 kr.` (`2.424 kr. → 0 kr.`). -/
theorem boligsikring2003Base_section33_cliff_nearest :
    boligsikringFinalKr boligsikringParams2003Base 60000 1 298166 .nearest = 2424 ∧
    boligsikringFinalKr boligsikringParams2003Base 60000 1 298167 .nearest = 0 := by
  decide

/-- Verbatim 2003-niveau Base Boligydelse `§ 33` Cliff Witness (`nearest`-12):
    `321.742 → 321.743 kr.` (`2.424 kr. → 0 kr.`). -/
theorem boligydelse2003Base_section33_cliff_nearest :
    boligydelseFinalKr boligydelseParams2003Base 60000 0 321742 .nearest = 2424 ∧
    boligydelseFinalKr boligydelseParams2003Base 60000 0 321743 .nearest = 0 := by
  decide

end DkRules.Boligstoette
