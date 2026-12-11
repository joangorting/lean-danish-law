import DkRules.Indexation
import DkRules.Personskat
import DkRules.Boerneydelse
import DkRules.Boligstoette

/-!
# Combined Individual & Household Effective Marginal Tax & Benefit Phase-Out Rate (EMTR) Theorems

Pure Core Lean 4 (zero Mathlib, zero floats, zero `sorry`, zero `native_decide`).

Proves exact formal characterizations of combined marginal tax + benefit clawback using **same-year
2026** statutory parameters across all three statutes (`params2026`, `benefitParams2026`,
`boligsikringParams2026`, `boligydelseParams2026` from `VEJ 2026/9336`) plus universal
parameter-general and rounding-agnostic theorems:

1. **Personskatteloven (2026) + Lov om en børne- og ungeydelse (§ 1 a)**:
   - Exact piecewise EMTR bounds across all 5 tax/benefit income zones (`44.57% / 52.07% / 54.07% / 59.07%`).
   - Exact non-overlap theorem (`grossKr ≤ 32.632 kr.` → `EMTR ≤ 57.07%`).
   - Global No-Cliff theorem (`disposableTaxChild_strictly_increasing_2026`).
2. **Personskatteloven (2026) + Lov om individuel boligstøtte (2026, `VEJ 2026/9336`)**:
   - Smooth pre-cliff EMTR bounds (`≤ 62.57%` / `≤ 75.07%` for Boligsikring; `≤ 67.07%` / `≤ 79.57%`
     for Boligydelse).
   - **Universal Rounding-Agnostic & Year-General Combined Cliff Theorem**: For ANY `§ 72`-regulated
     parameter year (`minPayoutKr ≥ 12`) and ANY `§ 24` rounding rule (`nearest`, `floor`, `ceil`),
     crossing the `§ 33` threshold forces a strict disposable-income drop of `≥ minPayoutKr - 1 kr.`.
   - **True Same-Year 2026 Concrete Cliff Theorems (`nearest`-12 administrative practice)**:
     - Boligsikring 2026 (`minPayoutKr = 3.696 kr.`): `+1 kr.` (`433.133 → 433.134 kr.`) causes
       a **`3.695,3701 kr.` net disposable loss (EMTR = `369.637,01%`)**.
     - Boligydelse 2026 (`minPayoutKr = 4.380 kr.`): `+1 kr.` (`539.737 → 539.738 kr.`) causes
       a **`4.379,3701 kr.` net disposable loss (EMTR = `438.037,01%`)**.
     - Boligsikring 2026 `§ 24` mini-cliff: `+1 kr.` (`300.066 → 300.067 kr.`) causes an
       **`11,3701 kr.` net disposable loss (EMTR = `1.237,01%`)**.
3. **Triple-Statute Single-Parent Household (2026: Tax + Child Benefit + Housing Benefit)**:
   - **Sharp Non-Overlap Ceiling (`62,57%`, NOT `77,07%`)**: Because 2026 Boligsikring is
     identically `0` for all `y ≥ 687.000 kr.` (for any legally eligible rent and any number of
     children), Boligsikring NEVER overlaps `topskat` (`777.900 kr.`), `børne- og ungeydelse`
     phase-out (`961.100 kr.`), or `toptopskat` (`2.592.700 kr.`).
   - Similarly, 2026 Boligydelse (`0` for `y ≥ 850.478 kr.`) NEVER overlaps child-benefit
     phase-out (`961.100 kr.`), tightening the triple-statute ceiling from `81,57%` to `74,57%`.
4. **Two-Adult / Married-Couple Household EMTR (2026)**:
   - 50/50 joint-custody 3-child household non-overlap (`EMTR ≤ 57,07%` for each parent).
   - **Married Secondary-Earner First-Krone Wedge (`§ 10, stk. 2` + `§ 8` Boligsikring)**:
     Earning the VERY FIRST KRONE (`y1 = 0 → 1 kr.`) triggers **`55,01%` pre-cliff EMTR**
     (`37,01%` lost spousal `personfradrag` transfer + `18,00%` joint-income boligsikring taper)
     versus `18,00%` for an unmarried cohabiting partner — and **`369.637,01%` EMTR** if the
     primary earner sits right at the joint `§ 33` cliff!
-/

namespace DkRules.CombinedEMTR

open DkRules.Indexation
open DkRules.Personskat
open DkRules.Boerneydelse
open DkRules.Boligstoette

/-! ## Part 1: Personskatteloven (2026) + Børne- og ungeydelse (§ 1 a) -/

/-- Combined 1-krone marginal loss (in `1/10_000 kr.` = bps) from Personskatteloven tax increase
    plus Børne- og ungeydelse phase-out at income `y`. -/
def emtrTaxChildBps (p : TaxParams) (aftrapGrKr grossKr y : Nat) : Nat :=
  (totalPersonalTax p (y + 1) - totalPersonalTax p y) +
  (netBenefitExact aftrapGrKr 200 grossKr y - netBenefitExact aftrapGrKr 200 grossKr (y + 1))

/-- Exact net disposable income (in `Int`, exact `1/10_000 kr.` units) for a single taxpayer
    combining Personskatteloven + Børne- og ungeydelse. -/
def disposableTaxChild (p : TaxParams) (aftrapGrKr grossKr y : Nat) : Int :=
  (y : Int) * 10000 - (totalPersonalTax p y : Int) + (netBenefitExact aftrapGrKr 200 grossKr y : Int)

/-- Theorem 1A: Exact 2026 Piecewise Combined EMTR Bounds (Personskat + Børneydelse, excl. kirkeskat). -/
theorem emtrTaxChild_2026_piecewise_bounds
    (kommuneBps : Nat) (hkom : kommuneBps ≤ 3256) (grossKr y : Nat) :
    (y < topskatGr2026 → emtrTaxChildBps (params2026 kommuneBps) boerneAftrapGr2026 grossKr y ≤ 4457) ∧
    (y < boerneAftrapGr2026 → emtrTaxChildBps (params2026 kommuneBps) boerneAftrapGr2026 grossKr y ≤ 5207) ∧
    (y < toptopskatGr2026 → emtrTaxChildBps (params2026 kommuneBps) boerneAftrapGr2026 grossKr y ≤ 5407) ∧
    emtrTaxChildBps (params2026 kommuneBps) boerneAftrapGr2026 grossKr y ≤ 5907 := by
  have ⟨hb1, hb2, hb3⟩ := marginalTaxRate_2026_bounds kommuneBps hkom y
  have hstep := totalPersonalTax_step (params2026 kommuneBps) y
  have hph := marginal_phaseout_le_200 boerneAftrapGr2026 grossKr y
  have hord : topskatGr2026 < boerneAftrapGr2026 ∧ boerneAftrapGr2026 < toptopskatGr2026 := by decide
  unfold emtrTaxChildBps
  rw [hstep]
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hy
    have h0 := marginal_phaseout_zero_below boerneAftrapGr2026 grossKr y (by omega)
    have ht := hb1 hy
    omega
  · intro hy
    have h0 := marginal_phaseout_zero_below boerneAftrapGr2026 grossKr y hy
    have ht := hb2 (by omega)
    omega
  · intro hy
    have ht := hb2 hy
    omega
  · omega

/-- Theorem 1B: Sharp Non-Overlap Bound for Typical Families (`grossKr ≤ 32.632 kr.`). -/
theorem emtrTaxChild_2026_non_overlap
    (kommuneBps : Nat) (hkom : kommuneBps ≤ 3256) (grossKr : Nat) (hgross : grossKr ≤ 32632)
    (y : Nat) :
    emtrTaxChildBps (params2026 kommuneBps) boerneAftrapGr2026 grossKr y ≤ 5707 := by
  have ⟨_, hb2, hb3⟩ := marginalTaxRate_2026_bounds kommuneBps hkom y
  have hstep := totalPersonalTax_step (params2026 kommuneBps) y
  have hph := marginal_phaseout_le_200 boerneAftrapGr2026 grossKr y
  unfold emtrTaxChildBps
  rw [hstep]
  by_cases hy : y < toptopskatGr2026
  · have ht := hb2 hy
    omega
  · have hge : toptopskatGr2026 ≤ y := by omega
    have hspan : boerneAftrapGr2026 + 50 * 32632 = toptopskatGr2026 := by decide
    have h0 := marginal_phaseout_zero_above boerneAftrapGr2026 grossKr y (by omega)
    omega

/-- Theorem 1C: Global No-Cliff & Strict Disposable-Income Monotonicity (Personskat + Børneydelse). -/
theorem disposableTaxChild_strictly_increasing_2026
    (kommuneBps kirkeBps : Nat) (hkom : kommuneBps ≤ 3256) (hkirke : kirkeBps ≤ 200)
    (grossKr y : Nat) :
    disposableTaxChild (params2026 kommuneBps kirkeBps) boerneAftrapGr2026 grossKr y <
      disposableTaxChild (params2026 kommuneBps kirkeBps) boerneAftrapGr2026 grossKr (y + 1) := by
  have hstep := totalPersonalTax_step (params2026 kommuneBps kirkeBps) y
  have hph := marginal_phaseout_le_200 boerneAftrapGr2026 grossKr y
  have hanti := netBenefitExact_antitone boerneAftrapGr2026 200 grossKr (Nat.le_succ y)
  have hceil : (params2026 kommuneBps kirkeBps).bundBps + (params2026 kommuneBps kirkeBps).kommuneBps +
      effMellemPersBps (params2026 kommuneBps kirkeBps) ≤ 4457 := by
    apply effMellemPersBps_skatteloft
    change 1201 + kommuneBps ≤ 4457
    omega
  have ⟨_, _, g3⟩ := marginalTaxRate_bounds_general (params2026 kommuneBps kirkeBps) y
  have hki : (params2026 kommuneBps kirkeBps).kirkeBps = kirkeBps := rfl
  have htp : (params2026 kommuneBps kirkeBps).topBps = 750 := rfl
  have htt : (params2026 kommuneBps kirkeBps).toptopBps = 500 := rfl
  have htax : marginalTaxRateBps (params2026 kommuneBps kirkeBps) y ≤ 5907 := by omega
  unfold disposableTaxChild
  rw [hstep]
  omega

/-! ## Part 2: Personskatteloven (2026) + Lov om individuel boligstøtte (2026 & Parametric) -/

/-- Smooth pre-cliff combined 1-krone marginal loss (in bps) for Personskat + Boligsikring. -/
def emtrTaxBoligsikringPreCliffBps (p : TaxParams) (bp : BoligsikringParams)
    (rentKr children y : Nat) (u30 : Bool := false) (exempt : Bool := false) : Nat :=
  (totalPersonalTax p (y + 1) - totalPersonalTax p y) +
  (boligsikringPreCliffExact bp rentKr children y u30 exempt -
    boligsikringPreCliffExact bp rentKr children (y + 1) u30 exempt)

/-- Smooth pre-cliff combined 1-krone marginal loss (in bps) for Personskat + Boligydelse. -/
def emtrTaxBoligydelsePreCliffBps (p : TaxParams) (bp : BoligydelseParams)
    (rentKr children y : Nat) : Nat :=
  (totalPersonalTax p (y + 1) - totalPersonalTax p y) +
  (boligydelsePreCliffExact bp rentKr children y -
    boligydelsePreCliffExact bp rentKr children (y + 1))

/-- Theorem 2A: Pre-Cliff Smooth Combined EMTR Bounds (parametric over ANY `§ 72` year!). -/
theorem emtrTaxBolig_precliff_bounds_2026
    (kommuneBps : Nat) (hkom : kommuneBps ≤ 3256)
    (bps : BoligsikringParams) (bpy : BoligydelseParams)
    (rentKr children y : Nat) (u30 exempt : Bool) :
    (y < topskatGr2026 →
      emtrTaxBoligsikringPreCliffBps (params2026 kommuneBps) bps rentKr children y u30 exempt ≤ 6257 ∧
      emtrTaxBoligydelsePreCliffBps (params2026 kommuneBps) bpy rentKr children y ≤ 6707) ∧
    emtrTaxBoligsikringPreCliffBps (params2026 kommuneBps) bps rentKr children y u30 exempt ≤ 7507 ∧
    emtrTaxBoligydelsePreCliffBps (params2026 kommuneBps) bpy rentKr children y ≤ 7957 := by
  have ⟨hb1, _, hb3⟩ := marginalTaxRate_2026_bounds kommuneBps hkom y
  have hstep := totalPersonalTax_step (params2026 kommuneBps) y
  have hs := boligsikringPreCliff_marginal_le_1800 bps rentKr children y u30 exempt
  have hy := boligydelsePreCliff_marginal_le_2250 bpy rentKr children y
  unfold emtrTaxBoligsikringPreCliffBps emtrTaxBoligydelsePreCliffBps
  rw [hstep]
  refine ⟨?_, by omega, by omega⟩
  intro hlt
  have ht := hb1 hlt
  omega

/-- Exact combined net disposable income (in `Int`, exact `1/10_000 kr.` units) including the
    ACTUAL statutory Boligsikring payout (`§ 22 + § 23 + § 24 + § 33`). -/
def disposableTaxBoligsikring (p : TaxParams) (bp : BoligsikringParams)
    (rentKr children y : Nat) (mode : Round12Mode := .nearest)
    (u30 : Bool := false) (exempt : Bool := false) : Int :=
  (y : Int) * 10000 - (totalPersonalTax p y : Int) +
    (boligsikringFinalKr bp rentKr children y mode u30 exempt : Int) * 10000

/-- Exact combined net disposable income (in `Int`, exact `1/10_000 kr.` units) including the
    ACTUAL statutory Boligydelse payout (`§ 21 + § 23 + § 24 + § 33`). -/
def disposableTaxBoligydelse (p : TaxParams) (bp : BoligydelseParams)
    (rentKr children y : Nat) (mode : Round12Mode := .nearest) : Int :=
  (y : Int) * 10000 - (totalPersonalTax p y : Int) +
    (boligydelseFinalKr bp rentKr children y mode : Int) * 10000

/-- Theorem 2B (UNIVERSAL, ROUNDING-AGNOSTIC & YEAR-GENERAL COMBINED `§ 33` CLIFF EXISTENCE):
    For **EVERY** `TaxParams`, **EVERY** `§ 72`-regulated `BoligsikringParams` with
    `minPayoutKr ≥ 12`, and **EVERY** `§ 24` rounding mode (`nearest`, `floor`, `ceil`):
    whenever a household qualifies for boligsikring at `y0` and exhausts eligibility at `y1`,
    there GUARANTEED exists a 1-krone step `y ∈ [y0, y1)` where combined net disposable income
    **strictly drops by at least `(minPayoutKr - 1) kr.`** (`EMTR > 100%`)! -/
theorem combined_boligsikring_exists_cliff_any_year_any_rounding
    (p : TaxParams) (bp : BoligsikringParams) (rentKr children : Nat)
    (mode : Round12Mode) (u30 exempt : Bool)
    (hmin : 12 ≤ bp.minPayoutKr) {y0 y1 : Nat} (hle : y0 ≤ y1)
    (hstart : bp.minPayoutKr ≤ boligsikringFinalKr bp rentKr children y0 mode u30 exempt)
    (hend : boligsikringFinalKr bp rentKr children y1 mode u30 exempt = 0) :
    ∃ y, y0 ≤ y ∧ y < y1 ∧
      disposableTaxBoligsikring p bp rentKr children y mode u30 exempt -
        disposableTaxBoligsikring p bp rentKr children (y + 1) mode u30 exempt ≥
          ((bp.minPayoutKr : Int) - 1) * 10000 := by
  have hcliff := section33_cliff_exists_any_rounding
    (fun y => round12Kr mode (boligsikringPreCliffExact bp rentKr children y u30 exempt))
    bp.minPayoutKr (by omega) hle hstart hend
  rcases hcliff with ⟨y, h1, h2, hdrop⟩
  refine ⟨y, h1, h2, ?_⟩
  have htax : totalPersonalTax p y ≤ totalPersonalTax p (y + 1) :=
    totalPersonalTax_mono p (by omega)
  unfold disposableTaxBoligsikring boligsikringFinalKr
  omega

/-- Theorem 2C (TRUE SAME-YEAR **2026** COMBINED BOLIGSIKRING `§ 33` CLIFF — `nearest`-12):
    Combining **2026 Personskatteloven** (`kommune = 25,00%`, `kirke = 0%`) with official
    **2026 Boligsikring** (`VEJ 2026/9336` TABEL 2, `minPayoutKr = 3.696 kr.`, 1 child,
    `85.000 kr.` eligible rent within `100.275 kr.` cap):
    Earning **+1 kr.** (`433.133 kr. → 433.134 kr.`) increases tax by `0,3701 kr.` and collapses
    boligsikring from `3.696 kr.` to `0 kr.`, causing **net disposable income to drop by
    `3.695,3701 kr.` (`36.953.701` ten-thousandths, EMTR = `369.637,01%`)**! -/
theorem combined_boligsikring_section33_cliff_2026 :
    disposableTaxBoligsikring (params2026 2500) boligsikringParams2026 85000 1 433133 .nearest -
      disposableTaxBoligsikring (params2026 2500) boligsikringParams2026 85000 1 433134 .nearest =
        36953701 := by
  decide

/-- Theorem 2D (TRUE SAME-YEAR **2026** COMBINED BOLIGYDELSE `§ 33` CLIFF — `nearest`-12):
    Combining **2026 Personskatteloven** (`kommune = 25,00%`, `kirke = 0%`) with official
    **2026 Boligydelse** (`VEJ 2026/9336` TABEL 1, `minPayoutKr = 4.380 kr.`, pensioner,
    0 children, `96.000 kr.` eligible rent within `113.000 kr.` cap):
    Earning **+1 kr.** (`539.737 kr. → 539.738 kr.`) increases tax by `0,3701 kr.` and collapses
    boligydelse from `4.380 kr.` to `0 kr.`, causing **net disposable income to drop by
    `4.379,3701 kr.` (`43.793.701` ten-thousandths, EMTR = `438.037,01%`)**! -/
theorem combined_boligydelse_section33_cliff_2026 :
    disposableTaxBoligydelse (params2026 2500) boligydelseParams2026 96000 0 539737 .nearest -
      disposableTaxBoligydelse (params2026 2500) boligydelseParams2026 96000 0 539738 .nearest =
        43793701 := by
  decide

/-- Theorem 2E (TRUE SAME-YEAR **2026** `§ 24` MOD-12 MINI-CLIFF — `nearest`-12):
    Even strictly ABOVE the 2026 `§ 33` cutoff (`3.696 kr.`), at `300.066 kr. → 300.067 kr.`
    (1 child, `85.000 kr.` eligible rent), exact pre-cliff boligsikring crosses the midpoint
    `27.642,00 kr.` (`27.642,12 → 27.641,94 kr.`), dropping rounded payout from `27.648 kr.` to
    `27.636 kr.` (`-12 kr.`) and reducing net disposable income by **`11,3701 kr.` (EMTR = `1.237,01%`)**! -/
theorem combined_boligsikring_section24_minicliff_2026 :
    boligsikringFinalKr boligsikringParams2026 85000 1 300066 .nearest = 27648 ∧
    boligsikringFinalKr boligsikringParams2026 85000 1 300067 .nearest = 27636 ∧
    disposableTaxBoligsikring (params2026 2500) boligsikringParams2026 85000 1 300066 .nearest -
      disposableTaxBoligsikring (params2026 2500) boligsikringParams2026 85000 1 300067 .nearest =
        113701 := by
  decide

/-! ## Part 3: Triple-Statute Single-Parent Household (2026 Sharp Non-Overlap Ceilings!) -/

/-- Combined 1-krone pre-cliff EMTR across ALL THREE STATUTES for a single-adult household
    receiving both *børne- og ungeydelse* and *boligsikring* (2026). -/
def emtrTripleSikringPreCliffBps (p : TaxParams) (aftrapGrKr grossChildKr : Nat)
    (bp : BoligsikringParams) (rentKr children y : Nat)
    (u30 : Bool := false) (exempt : Bool := false) : Nat :=
  (totalPersonalTax p (y + 1) - totalPersonalTax p y) +
  (netBenefitExact aftrapGrKr 200 grossChildKr y -
    netBenefitExact aftrapGrKr 200 grossChildKr (y + 1)) +
  (boligsikringPreCliffExact bp rentKr children y u30 exempt -
    boligsikringPreCliffExact bp rentKr children (y + 1) u30 exempt)

/-- Combined 1-krone pre-cliff EMTR across ALL THREE STATUTES for a pensioner household
    receiving both *børne- og ungeydelse* and *boligydelse* (2026). -/
def emtrTripleYdelsePreCliffBps (p : TaxParams) (aftrapGrKr grossChildKr : Nat)
    (bp : BoligydelseParams) (rentKr children y : Nat) : Nat :=
  (totalPersonalTax p (y + 1) - totalPersonalTax p y) +
  (netBenefitExact aftrapGrKr 200 grossChildKr y -
    netBenefitExact aftrapGrKr 200 grossChildKr (y + 1)) +
  (boligydelsePreCliffExact bp rentKr children y -
    boligydelsePreCliffExact bp rentKr children (y + 1))

/-- Theorem 3A (TRIPLE-STATUTE 2026 SHARP CEILING — BOLIGSIKRING NON-OVERLAP):
    Naively adding the maximum marginal rates of Personskatteloven (`57,07%`), Børne- og
    ungeydelse (`2,00%`), and Boligsikring (`18,00%`) gives `77,07%`.
    HOWEVER, because 2026 Boligsikring (`VEJ 2026/9336`) is identically `0` for all `y ≥ 687.000 kr.`
    (strictly below `topskatGr2026 = 777.900 kr.` and `boerneAftrapGr2026 = 961.100 kr.`), for
    **EVERY** legally eligible rent (`rentKr ≤ maxEligibleRentKr 95500 children`), **EVERY** number
    of children, **EVERY** `grossChildKr`, and **EVERY** Danish municipality (`kommuneBps ≤ 3256`,
    excl. kirkeskat), the TRUE global pre-cliff triple-statute EMTR ceiling is **`62,57%`** (`6257 bps`)
    — a **14,50 percentage point** formal tightening! -/
theorem emtrTripleSikring_2026_sharp_ceiling
    (kommuneBps : Nat) (hkom : kommuneBps ≤ 3256)
    (grossChildKr rentKr children y : Nat) (u30 exempt : Bool)
    (hrent : rentKr ≤ maxEligibleRentKr boligsikringParams2026.maxRentBaseKr children) :
    emtrTripleSikringPreCliffBps (params2026 kommuneBps) boerneAftrapGr2026 grossChildKr
      boligsikringParams2026 rentKr children y u30 exempt ≤ 6257 := by
  have ⟨hb1, _, hb3⟩ := marginalTaxRate_2026_bounds kommuneBps hkom y
  have hstep := totalPersonalTax_step (params2026 kommuneBps) y
  have hph := marginal_phaseout_le_200 boerneAftrapGr2026 grossChildKr y
  have hbs := boligsikringPreCliff_marginal_le_1800 boligsikringParams2026 rentKr children y u30 exempt
  have hord : 687000 < topskatGr2026 ∧ topskatGr2026 < boerneAftrapGr2026 := by decide
  unfold emtrTripleSikringPreCliffBps
  rw [hstep]
  by_cases hy : y < 687000
  · have ht := hb1 (by omega)
    have hc := marginal_phaseout_zero_below boerneAftrapGr2026 grossChildKr y (by omega)
    omega
  · have hge : 687000 ≤ y := by omega
    have hbz := boligsikring2026_zero_of_ge_687000 rentKr children y u30 exempt hrent hge
    have hbz1 := boligsikring2026_zero_of_ge_687000 rentKr children (y + 1) u30 exempt hrent (by omega)
    rw [hbz, hbz1]
    omega

/-- Theorem 3B (TRIPLE-STATUTE 2026 SHARP CEILING — BOLIGYDELSE NON-OVERLAP):
    Similarly, because 2026 Boligydelse (`VEJ 2026/9336`) is identically `0` for all `y ≥ 850.478 kr.`
    (strictly below `boerneAftrapGr2026 = 961.100 kr.` and `toptopskatGr2026 = 2.592.700 kr.`),
    Boligydelse NEVER overlaps child-benefit phase-out or toptopskat, tightening the naive
    `57,07% + 2,00% + 22,50% = 81,57%` ceiling to **`74,57%`** (`7457 bps` = `52,07%` topskat + `22,50%`
    boligydelse)! -/
theorem emtrTripleYdelse_2026_sharp_ceiling
    (kommuneBps : Nat) (hkom : kommuneBps ≤ 3256)
    (grossChildKr rentKr children y : Nat)
    (hrent : rentKr ≤ maxEligibleRentKr boligydelseParams2026.maxRentBaseKr children) :
    emtrTripleYdelsePreCliffBps (params2026 kommuneBps) boerneAftrapGr2026 grossChildKr
      boligydelseParams2026 rentKr children y ≤ 7457 := by
  have ⟨_, hb2, hb3⟩ := marginalTaxRate_2026_bounds kommuneBps hkom y
  have hstep := totalPersonalTax_step (params2026 kommuneBps) y
  have hph := marginal_phaseout_le_200 boerneAftrapGr2026 grossChildKr y
  have hby := boligydelsePreCliff_marginal_le_2250 boligydelseParams2026 rentKr children y
  have hord : 850478 < boerneAftrapGr2026 ∧ boerneAftrapGr2026 < toptopskatGr2026 := by decide
  unfold emtrTripleYdelsePreCliffBps
  rw [hstep]
  by_cases hy : y < 850478
  · have ht := hb2 (by omega)
    have hc := marginal_phaseout_zero_below boerneAftrapGr2026 grossChildKr y (by omega)
    omega
  · have hge : 850478 ≤ y := by omega
    have hbz := boligydelse2026_zero_of_ge_850478 rentKr children y hrent hge
    have hbz1 := boligydelse2026_zero_of_ge_850478 rentKr children (y + 1) hrent (by omega)
    rw [hbz, hbz1]
    omega

/-! ## Part 4: Two-Adult & Married-Couple Household EMTR Proofs (2026) -/

/-- Exact combined household net disposable income (`Int`, `1/10_000 kr.`) for a cohabiting
    **married couple** (`§ 10, stk. 2` spousal `personfradrag` transfer) with individual incomes
    `y1, y2`, individual `§ 1 a` child-benefit shares `gross1, gross2`, and joint-income (`§ 8`)
    Boligsikring (`y1 + y2`). -/
def marriedCoupleDisposable2026 (p : TaxParams) (gross1 gross2 : Nat)
    (bp : BoligsikringParams) (rentKr children y1 y2 : Nat)
    (mode : Round12Mode := .nearest) (u30 : Bool := false) (exempt : Bool := false) : Int :=
  ((y1 + y2 : Nat) : Int) * 10000
  - (marriedCouplePersonalTax p y1 y2 : Int)
  + (netBenefit2026Exact gross1 y1 : Int)
  + (netBenefit2026Exact gross2 y2 : Int)
  + (boligsikringFinalKr bp rentKr children (y1 + y2) mode u30 exempt : Int) * 10000

/-- Pre-cliff household marginal rate (bps) on spouse 1's income `y1` for a married couple
    combining `§ 10, stk. 2` spousal transfer tax + spouse 1's `§ 1 a` child-benefit phase-out
    + joint-income (`y1 + y2`) Boligsikring taper. -/
def marriedCouplePreCliffEmtrLeftBps (p : TaxParams) (gross1 : Nat)
    (bp : BoligsikringParams) (rentKr children y1 y2 : Nat)
    (u30 : Bool := false) (exempt : Bool := false) : Nat :=
  (marriedCouplePersonalTax p (y1 + 1) y2 - marriedCouplePersonalTax p y1 y2) +
  (netBenefit2026Exact gross1 y1 - netBenefit2026Exact gross1 (y1 + 1)) +
  (boligsikringPreCliffExact bp rentKr children (y1 + y2) u30 exempt -
    boligsikringPreCliffExact bp rentKr children (y1 + 1 + y2) u30 exempt)

/-- Theorem 4A (TWO-PARENT 50/50 CUSTODY 3-CHILD NON-OVERLAP IN 2026):
    For ANY cohabiting parents sharing 50/50 custody (`§ 4, stk. 1`) of ANY 3 children of ANY
    age brackets (`b1, b2, b3`) at official 2026 rates (`21.480 / 16.992 / 13.368 kr.`), each
    parent's gross share is `≤ 32.220 kr. ≤ 32.632 kr.`, so NEITHER parent can ever hit the
    `59,07%` overlap (`emtrTaxChildBps ≤ 57,07%` globally for all incomes `y`)! -/
theorem couple_three_children_2026_no_toptopskat_overlap
    (kommuneBps : Nat) (hkom : kommuneBps ≤ 3256)
    (b1 b2 b3 : AgeBracket) (y : Nat) :
    emtrTaxChildBps (params2026 kommuneBps) boerneAftrapGr2026
      (grossAnnualKr benefitParams2026 true [b1, b2, b3]) y ≤ 5707 := by
  apply emtrTaxChild_2026_non_overlap kommuneBps hkom
  exact grossAnnual2026_shared_three_le_32632 b1 b2 b3

/-- Theorem 4B (MARRIED SECONDARY-EARNER FIRST-KRONE WEDGE — `§ 10, stk. 2` + `§ 8` BOLIGSIKRING):
    For a married couple (`kommune = 25,00%`, `kirke = 0%`, 1 child, `85.000 kr.` eligible rent)
    where primary earner earns `y2 = 250.000 kr.` and stay-at-home spouse moves from `y1 = 0 → 1 kr.`
    (far below `personfradrag = 54.100 kr.`):
    - An **unmarried** cohabiting secondary earner faces `0,00%` income tax + `18,00%` boligsikring
      taper = **`18,00%` (`1800 bps`)** pre-cliff EMTR.
    - A **married** secondary earner loses `1 kr.` of transferred spousal `personfradrag`
      (`§ 10, stk. 2`, `37,01%`) PLUS `18,00%` joint-income boligsikring taper (`§ 8`) =
      **`55,01%` (`5501 bps`)** pre-cliff EMTR on the VERY FIRST KRONE earned! -/
theorem marriedCouple_tax_boligsikring_first_krone_wedge_2026 :
    marriedCouplePreCliffEmtrLeftBps (params2026 2500) 0 boligsikringParams2026 85000 1 0 250000 = 5501 ∧
    ((totalPersonalTax (params2026 2500) 1 - totalPersonalTax (params2026 2500) 0) +
     (boligsikringPreCliffExact boligsikringParams2026 85000 1 250000 -
      boligsikringPreCliffExact boligsikringParams2026 85000 1 250001)) = 1800 := by
  decide

/-- Theorem 4C (MARRIED CROSS-EARNER `§ 33` CLIFF EXTERNALITY AT `y1 = 0 → 1 kr.`):
    Because `Boligstøtteloven § 8` aggregates `y1 + y2` while `Personskatteloven § 10, stk. 2`
    transfers unused `personfradrag`: when primary earner has `y2 = 433.133 kr.` (1 child,
    `85.000 kr.` rent, `25%` kommuneskat) and the stay-at-home spouse earns their **VERY FIRST KRONE**
    (`y1 = 0 → 1 kr.`), household net disposable income collapses by **`3.695,3701 kr.`**
    (**EMTR = `369.637,01%` on the very first krone of secondary labor supply!**). -/
theorem marriedCouple_joint_boligsikring_cliff_at_zero_earner_2026 :
    marriedCoupleDisposable2026 (params2026 2500) 10740 10740 boligsikringParams2026 85000 1 0 433133 .nearest -
    marriedCoupleDisposable2026 (params2026 2500) 10740 10740 boligsikringParams2026 85000 1 1 433133 .nearest =
      36953701 := by
  decide

end DkRules.CombinedEMTR
