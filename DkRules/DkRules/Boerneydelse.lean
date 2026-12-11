import DkRules.Indexation

/-!
# Lov om en børne- og ungeydelse — Exact Formalization in Core Lean 4

Pure Core Lean 4 (zero Mathlib, zero floats, zero `sorry`, zero `native_decide`).

Verbatim statutory basis:
- `A20250060329` (`LBKH /eli/lta/2025/603`): Bekendtgørelse af lov om en børne- og ungeydelse
  - `§ 1, stk. 1–2`: Age brackets & statutory 2011-niveau base annual rates:
    - Age 0–2 (`< 3`):    `16.992 kr.` / year (quarterly per § 5, stk. 3)
    - Age 3–6 (`3..6`):   `13.452 kr.` / year (quarterly per § 5, stk. 3)
    - Age 7–14 (`7..14`): `10.584 kr.` / year (quarterly per § 5, stk. 3)
    - Age 15–17 (`15..17`): `10.584 kr.` / year (monthly per § 5, stk. 4 — ungeydelse)
  - `§ 1, stk. 3`: CPI indexation (Danmarks Statistik vs 2009 minus 3.9 pct points, rounded to
    nearest multiple of 12 kr. — **changed to 24 kr. from 1 Jan 2026** by `A20250164230` § 1, nr. 1!).
  - `§ 1 a, stk. 1 & 3` (effective 2026 for mellemskat base per `A20240048230` § 4 & § 10, stk. 4):
    Total annual benefit received by an individual is reduced by `2 pct.` (`200 bps`) of the
    individual's mellemskat income base exceeding `700.000 kr. (2010-niveau)` (regulated by
    Personskatteloven § 20 → `961.100 kr.` in 2026).
  - `§ 4, stk. 1`: Joint custody defaults to 50/50 split between parents, each half rounded up
    to whole kroner, with `§ 1 a` phase-out applied individually to each recipient.
-/

namespace DkRules.Boerneydelse

open DkRules.Indexation

/-- Statutory age brackets under Lov om en børne- og ungeydelse § 1, stk. 1–2. -/
inductive AgeBracket where
  | age0to2   -- indtil det fyldte 3. år (quarterly)
  | age3to6   -- fra og med 3. år indtil 7. år (quarterly)
  | age7to14  -- fra og med 7. år indtil 15. år (quarterly)
  | age15to17 -- 15–17 år: ungeydelse (monthly)
  deriving Repr, DecidableEq

/-- Annual rates per age bracket (in whole kroner) plus § 20-regulated phase-out threshold
    and statutory phase-out rate (`200 bps = 2%`). -/
structure BenefitParams where
  rate0to2Kr   : Nat
  rate3to6Kr   : Nat
  rate7to14Kr  : Nat
  rate15to17Kr : Nat
  aftrapGrKr   : Nat
  aftrapBps    : Nat := 200  -- § 1 a, stk. 1: 2 pct.
  deriving Repr

/-- Verbatim statutory 2011-niveau base rates (`§ 1, stk. 1–2`) paired with 2010-niveau base
    phase-out threshold (`700.000 kr.`, `§ 1 a, stk. 1`). -/
def baseParams2011 : BenefitParams where
  rate0to2Kr   := 16992
  rate3to6Kr   := 13452
  rate7to14Kr  := 10584
  rate15to17Kr := 10584
  aftrapGrKr   := baseBoerneAftrapGr2010
  aftrapBps    := 200

/-- Official CPI-indexed **2025** annual rates (pre-`2025/1642` mod-12 rounding, verified from
    Skatteministeriet `skm_boerneydelse_historik.html`) paired with 2025 `§ 20`-regulated
    phase-out threshold (`regulate20 700000 1310 = 917.000 kr.`). -/
def benefitParams2025 : BenefitParams where
  rate0to2Kr   := 21168
  rate3to6Kr   := 16764
  rate7to14Kr  := 13188
  rate15to17Kr := 13188
  aftrapGrKr   := regulate20 baseBoerneAftrapGr2010 (reguleringstalFor 2025)
  aftrapBps    := 200

/-- Official CPI-indexed **2026** annual rates (post-`LOVC /eli/lta/2025/1642` mod-24 rounding,
    verified from Skatteministeriet `skm_boerneydelse_satser.html`) paired with kernel-derived
    2026 `§ 20` phase-out threshold (`961.100 kr.`). -/
def benefitParams2026 : BenefitParams where
  rate0to2Kr   := 21480
  rate3to6Kr   := 16992
  rate7to14Kr  := 13368
  rate15to17Kr := 13368
  aftrapGrKr   := boerneAftrapGr2026
  aftrapBps    := 200

/-- Look up annual gross benefit (kr.) for a single child's age bracket. -/
def childAnnualKr (bp : BenefitParams) : AgeBracket → Nat
  | .age0to2   => bp.rate0to2Kr
  | .age3to6   => bp.rate3to6Kr
  | .age7to14  => bp.rate7to14Kr
  | .age15to17 => bp.rate15to17Kr

/-- Statutory `§ 4, stk. 1` share for one recipient given `sharedCustody : Bool`:
    - If `sharedCustody = false` (sole recipient, § 4, stk. 5), recipient gets 100% (`a`).
    - If `sharedCustody = true` (joint custody, § 4, stk. 1), recipient gets `ceil(a / 2)`. -/
def recipientChildShareKr (sharedCustody : Bool) (annualKr : Nat) : Nat :=
  if sharedCustody then (annualKr + 1) / 2 else annualKr

/-- Total annual gross børne- og ungeydelse (kr.) for a recipient with a list of children. -/
def grossAnnualKr (bp : BenefitParams) (sharedCustody : Bool) (children : List AgeBracket) : Nat :=
  children.foldl (fun acc b => acc + recipientChildShareKr sharedCustody (childAnnualKr bp b)) 0

/-- `§ 1 a, stk. 4` phase-out income base adjustment:
    Deducts the recipient's grossed-up `aldersopsparing` / `aldersforsikring` / `supplerende
    engangssum` contributions (`aldersopsparingKr / 0.6 = 5 * aldersopsparingKr / 3`, floored
    to whole kroner) from the mellemskat income base `y`. -/
def phaseoutIncomeBaseKr (y aldersopsparingKr : Nat) : Nat :=
  y - (5 * aldersopsparingKr) / 3

/-- Net annual børne- og ungeydelse in exact `1/10_000 kr.` units after `§ 1 a, stk. 1`
    phase-out (`2 pct.` of `max(0, y - aftrapGrKr)`), floored at 0 via `Nat` subtraction. -/
def netBenefitExact (aftrapGrKr aftrapBps grossKr y : Nat) : Nat :=
  (grossKr * 10000) - (aftrapBps * (y - aftrapGrKr))

/-- Net annual børne- og ungeydelse incorporating the `§ 1 a, stk. 4` `aldersopsparing / 0.6`
    income-base deduction. -/
def netBenefitWithAldersopsparingExact
    (aftrapGrKr aftrapBps grossKr y aldersopsparingKr : Nat) : Nat :=
  netBenefitExact aftrapGrKr aftrapBps grossKr (phaseoutIncomeBaseKr y aldersopsparingKr)

/-- Specialization for 2026 statutory phase-out rules (`aftrapGr = 961.100 kr.`, `rate = 2,00%`). -/
def netBenefit2026Exact (grossKr y : Nat) : Nat :=
  netBenefitExact boerneAftrapGr2026 200 grossKr y

/-! ## Core Formal Theorems (0 sorry, 0 native_decide) -/

/-- 1. Exact Statutory Rounding Theorem for `LOVC /eli/lta/2025/1642` § 1, nr. 1 (effective 1 Jan 2026):
    Changing the rounding modulus in `§ 1, stk. 3` from `12` to `24` guarantees that every
    regulated annual amount `a` divisible by `24`:
    (a) divides evenly across 4 quarters × 2 equal-split parents (`8 ∣ a`),
    (b) divides evenly across 12 months × 2 equal-split parents (`24 ∣ a`), and
    (c) eliminates the `§ 4, stk. 1` ceiling-rounding surplus (`2 * ceil((a/12)/2) = a/12` and
        `2 * ceil((a/4)/2) = a/4`). -/
theorem mod24_eliminates_split_rounding_anomaly (a : Nat) (h : 24 ∣ a) :
    (8 ∣ a) ∧
    (2 * (((a / 12) + 1) / 2) = a / 12) ∧
    (2 * (((a / 4) + 1) / 2) = a / 4) := by
  rcases h with ⟨k, rfl⟩
  refine ⟨⟨3 * k, by omega⟩, ?_, ?_⟩
  · have h1 : 24 * k / 12 = 2 * k := by omega
    rw [h1]
    omega
  · have h2 : 24 * k / 4 = 6 * k := by omega
    rw [h2]
    omega

/-- Universal pre-2026 mod-12 anomaly theorem (monthly *ungeydelse*, `§ 5, stk. 4`):
    Any annual amount `a` divisible by `12` but NOT by `24` yields an odd monthly payout `a / 12`,
    so `§ 4, stk. 1`'s ceiling-half split (`ceil((a/12)/2)`) overpays by `+1 kr./month`. -/
theorem mod12_not_mod24_monthly_split_anomaly (a : Nat) (h12 : 12 ∣ a) (h24 : ¬(24 ∣ a)) :
    2 * (((a / 12) + 1) / 2) = a / 12 + 1 := by
  rcases h12 with ⟨k, rfl⟩
  have hodd : k % 2 = 1 := by
    rcases Nat.mod_two_eq_zero_or_one k with heven | hodd
    · exfalso
      apply h24
      exact ⟨k / 2, by omega⟩
    · exact hodd
  have hdiv : 12 * k / 12 = k := by omega
  rw [hdiv]
  omega

/-- Universal pre-2026 mod-12 anomaly theorem (quarterly *børneydelse*, `§ 5, stk. 3`):
    Any annual amount `a` divisible by `12` but NOT by `24` ALSO yields an odd quarterly payout
    `a / 4 = 3 * (a / 12)`, so `§ 4, stk. 1`'s ceiling-half split overpays by `+1 kr./quarter`. -/
theorem mod12_not_mod24_quarterly_split_anomaly (a : Nat) (h12 : 12 ∣ a) (h24 : ¬(24 ∣ a)) :
    2 * (((a / 4) + 1) / 2) = a / 4 + 1 := by
  rcases h12 with ⟨k, rfl⟩
  have hodd : k % 2 = 1 := by
    rcases Nat.mod_two_eq_zero_or_one k with heven | hodd
    · exfalso
      apply h24
      exact ⟨k / 2, by omega⟩
    · exact hodd
  have hdiv : 12 * k / 4 = 3 * k := by omega
  rw [hdiv]
  omega

/-- Concrete quarterly witness (`§ 5, stk. 3`): the verbatim 2011-niveau base rate `13.452 kr.`
    for age 3–6 *børneydelse* (paid **quarterly**, NOT monthly) is divisible by `12` but not `24`,
    giving an odd quarterly payout `3.363 kr.` and a `+1 kr./quarter` ceiling-split overpayment. -/
theorem base2011_age3to6_quarterly_split_anomaly :
    (12 ∣ 13452) ∧ ¬(24 ∣ 13452) ∧ (13452 / 4 = 3363) ∧
    (2 * (((13452 / 4) + 1) / 2) = 13452 / 4 + 1) := by
  decide

/-- Concrete monthly witness (`§ 5, stk. 4`): the actual pre-amendment **2025** *ungeydelse* rate
    `13.188 kr.` (age 15–17, paid **monthly**, from Skatteministeriet `skm_boerneydelse_historik.html`)
    was divisible by `12` but not `24`, giving an odd monthly payout `1.099 kr.` and a real-world
    `+1 kr./month` (`+12 kr./year`) ceiling-split overpayment! -/
theorem ungeydelse_2025_monthly_split_anomaly :
    (12 ∣ benefitParams2025.rate15to17Kr) ∧
    ¬(24 ∣ benefitParams2025.rate15to17Kr) ∧
    (benefitParams2025.rate15to17Kr / 12 = 1099) ∧
    (2 * (((benefitParams2025.rate15to17Kr / 12) + 1) / 2) =
      benefitParams2025.rate15to17Kr / 12 + 1) := by
  decide

/-- Post-amendment **2026** verification: all four official 2026 CPI-indexed rates (`21.480`,
    `16.992`, `13.368`, `13.368 kr.`) are divisible by `24`, eliminating both quarterly and
    monthly split-rounding anomalies under `LOVC /eli/lta/2025/1642`. -/
theorem boerneydelse_2026_all_dvd_24 :
    (24 ∣ benefitParams2026.rate0to2Kr) ∧
    (24 ∣ benefitParams2026.rate3to6Kr) ∧
    (24 ∣ benefitParams2026.rate7to14Kr) ∧
    (24 ∣ benefitParams2026.rate15to17Kr) := by
  decide

/-- 2. Boundedness & Non-Negativity: net benefit is always in `[0, grossKr * 10_000]`. -/
theorem netBenefitExact_le_gross (aftrapGrKr aftrapBps grossKr y : Nat) :
    netBenefitExact aftrapGrKr aftrapBps grossKr y ≤ grossKr * 10000 := by
  unfold netBenefitExact
  exact Nat.sub_le _ _

/-- 3. Antitonicity: net benefit is monotone non-increasing in income `y`. -/
theorem netBenefitExact_antitone (aftrapGrKr aftrapBps grossKr : Nat) {y1 y2 : Nat} (h : y1 ≤ y2) :
    netBenefitExact aftrapGrKr aftrapBps grossKr y2 ≤
      netBenefitExact aftrapGrKr aftrapBps grossKr y1 := by
  unfold netBenefitExact
  have hsub : y1 - aftrapGrKr ≤ y2 - aftrapGrKr := Nat.sub_le_sub_right h _
  have hmul : aftrapBps * (y1 - aftrapGrKr) ≤ aftrapBps * (y2 - aftrapGrKr) :=
    Nat.mul_le_mul_left aftrapBps hsub
  omega

/-- 4. Exact Exhaustion Threshold: for `aftrapBps = 200` (2%), the benefit reaches 0
    if and only if `grossKr = 0` or `y ≥ aftrapGrKr + 50 * grossKr`. -/
theorem netBenefitExact_zero_iff (aftrapGrKr grossKr y : Nat) :
    netBenefitExact aftrapGrKr 200 grossKr y = 0 ↔
      grossKr = 0 ∨ aftrapGrKr + 50 * grossKr ≤ y := by
  unfold netBenefitExact
  omega

theorem netBenefitExact_zero_of_ge (aftrapGrKr grossKr y : Nat)
    (h : aftrapGrKr + 50 * grossKr ≤ y) :
    netBenefitExact aftrapGrKr 200 grossKr y = 0 := by
  rw [netBenefitExact_zero_iff]
  exact Or.inr h

/-- 5. Global Marginal Phase-Out Bound (No Cliff!):
    For EVERY income `y : Nat` and EVERY `grossKr : Nat`, earning 1 additional krone reduces
    net børne- og ungeydelse by AT MOST `200` (`2.00%`). -/
theorem marginal_phaseout_le_200 (aftrapGrKr grossKr y : Nat) :
    netBenefitExact aftrapGrKr 200 grossKr y -
      netBenefitExact aftrapGrKr 200 grossKr (y + 1) ≤ 200 := by
  unfold netBenefitExact
  omega

/-- 6. Zero Phase-Out Below Threshold: for `y < aftrapGrKr`, marginal drop is `0`. -/
theorem marginal_phaseout_zero_below (aftrapGrKr grossKr y : Nat) (hy : y < aftrapGrKr) :
    netBenefitExact aftrapGrKr 200 grossKr y -
      netBenefitExact aftrapGrKr 200 grossKr (y + 1) = 0 := by
  unfold netBenefitExact
  have h1 : y - aftrapGrKr = 0 := by omega
  have h2 : y + 1 - aftrapGrKr = 0 := by omega
  rw [h1, h2]
  omega

/-- 7. Zero Phase-Out Above Exhaustion: for `aftrapGrKr + 50 * grossKr ≤ y`, marginal drop is `0`. -/
theorem marginal_phaseout_zero_above (aftrapGrKr grossKr y : Nat)
    (hy : aftrapGrKr + 50 * grossKr ≤ y) :
    netBenefitExact aftrapGrKr 200 grossKr y -
      netBenefitExact aftrapGrKr 200 grossKr (y + 1) = 0 := by
  unfold netBenefitExact
  omega

/-- 8. Exact Active-Zone Marginal Phase-Out (`2.00%` = `200 bps`):
    Strictly inside the phase-out interval `[aftrapGrKr, aftrapGrKr + 50 * grossKr)`,
    each additional krone reduces net benefit by EXACTLY `200` (`0.02 kr.`). -/
theorem marginal_phaseout_exact_active (aftrapGrKr grossKr y : Nat)
    (hlo : aftrapGrKr ≤ y) (hhi : y + 1 ≤ aftrapGrKr + 50 * grossKr) :
    netBenefitExact aftrapGrKr 200 grossKr y -
      netBenefitExact aftrapGrKr 200 grossKr (y + 1) = 200 := by
  unfold netBenefitExact
  omega

/-- 9. Exact 2026 Toptopskat Non-Overlap Criterion:
    In 2026, `toptopskatGr2026 - boerneAftrapGr2026 = 2.592.700 - 961.100 = 1.631.600 kr.`.
    At `2%` phase-out, `1.631.600 * 2% = 32.632 kr.`.
    Therefore, if an individual recipient's gross annual child benefit is `≤ 32.632 kr.`
    (true for virtually all 50/50 split cohabiting parents with 1–3 children!), their
    børne- og ungeydelse is COMPLETELY EXHAUSTED before toptopskat begins at `2.592.700 kr.`,
    so the `2%` benefit clawback and the `5%` toptopskat NEVER overlap! -/
theorem boerneydelse_exhausted_before_toptopskat_2026 (grossKr y : Nat)
    (hgross : grossKr ≤ 32632) (hy : toptopskatGr2026 ≤ y) :
    netBenefit2026Exact grossKr y = 0 := by
  unfold netBenefit2026Exact
  apply netBenefitExact_zero_of_ge
  have hspan : boerneAftrapGr2026 + 50 * 32632 = toptopskatGr2026 := by decide
  omega

/-- 10. `§ 1 a, stk. 4` (`aldersopsparing / 0.6`) Reduction & Monotonicity:
    With zero `aldersopsparing` contributions, `netBenefitWithAldersopsparingExact` coincides
    identically with `netBenefitExact`; higher `aldersopsparing` contributions never decrease
    net børne- og ungeydelse. -/
theorem netBenefitWithAldersopsparing_zero (aftrapGrKr aftrapBps grossKr y : Nat) :
    netBenefitWithAldersopsparingExact aftrapGrKr aftrapBps grossKr y 0 =
      netBenefitExact aftrapGrKr aftrapBps grossKr y := by
  unfold netBenefitWithAldersopsparingExact phaseoutIncomeBaseKr
  simp

theorem netBenefitWithAldersopsparing_mono_aldersopsparing
    (aftrapGrKr aftrapBps grossKr y : Nat) {a1 a2 : Nat} (h : a1 ≤ a2) :
    netBenefitWithAldersopsparingExact aftrapGrKr aftrapBps grossKr y a1 ≤
      netBenefitWithAldersopsparingExact aftrapGrKr aftrapBps grossKr y a2 := by
  unfold netBenefitWithAldersopsparingExact phaseoutIncomeBaseKr
  apply netBenefitExact_antitone
  have hdiv : (5 * a1) / 3 ≤ (5 * a2) / 3 := Nat.div_le_div_right (by omega)
  omega

/-- 11. 2026 3-Child Shared-Custody Upper Bound:
    Under official 2026 CPI-indexed rates (`21.480 / 16.992 / 13.368 kr.`), ANY 1, 2, or 3 children
    of ANY age brackets split 50/50 (`§ 4, stk. 1`) give each parent at most `32.220 kr./year`
    (`≤ 32.632 kr.`), guaranteeing exhaustion strictly before `toptopskatGr2026 = 2.592.700 kr.`. -/
theorem childAnnual2026_le_21480 (b : AgeBracket) :
    childAnnualKr benefitParams2026 b ≤ 21480 := by
  cases b <;> decide

theorem grossAnnual2026_shared_three_le_32632 (b1 b2 b3 : AgeBracket) :
    grossAnnualKr benefitParams2026 true [b1, b2, b3] ≤ 32632 := by
  have h1 := childAnnual2026_le_21480 b1
  have h2 := childAnnual2026_le_21480 b2
  have h3 := childAnnual2026_le_21480 b3
  unfold grossAnnualKr recipientChildShareKr
  simp only [List.foldl, ite_true]
  omega

end DkRules.Boerneydelse
