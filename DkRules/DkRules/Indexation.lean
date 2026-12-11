/-!
# Personskatteloven § 20 — Statutory Indexation (`Reguleringstal`)

Pure Core Lean 4 (zero Mathlib, zero floats, zero `sorry`, zero `native_decide`).

Formalizes verbatim `personskattelovens § 20` (`A20210128429`, `/eli/lta/2021/1284`):
- `§ 20, stk. 3`: `reguleringstal = 100,0` for income years 2009–2013 (represented in tenths as `1000`).
- `§ 20, stk. 1`: `R_t = round_1dec(R_{t-1} * (100 + 2,0 + tilpasningsprocent_t) / 100)`.
- `§ 20, stk. 2`: `regulate20 base R = ceil_100(base * R / 1000)` (rounded UP to the nearest krone
  amount divisible by 100).

The 13 official `tilpasningsprocent` values (in tenths of a percentage point, e.g. `+2,8% = 28`,
`-0,2% = -2`) are taken verbatim from the 13 ministerial decrees `B20130104605`–`B20250105605`
(`/eli/lta/2013/1046` through `/eli/lta/2025/1056`).
-/

namespace DkRules.Indexation

/-- Round `num / den` (for `num ≥ 0`, `den > 0`) to the nearest integer (half-up). -/
def roundHalfUp (num den : Nat) : Nat :=
  (2 * num + den) / (2 * den)

/-- One annual step of Personskatteloven § 20, stk. 1.
    `regTenths` is the previous year's reguleringstal multiplied by 10 (e.g. `100.0 ↦ 1000`).
    `tilpasningTenths : Int` is the ministerial tilpasningsprocent in tenths of a pct point
    (e.g. `-0.2% ↦ -2`, `+2.8% ↦ 28`).
    Because `100.0% + 2.0% + tilpasning` in tenths of a pct point is `1020 + tilpasningTenths`,
    multiplying `regTenths` by `(1020 + tilpasningTenths)` and dividing by `1000` with
    half-up rounding yields the next year's `regTenths` with exact 1-decimal precision. -/
def nextReguleringstal (regTenths : Nat) (tilpasningTenths : Int) : Nat :=
  let factorInt : Int := 1020 + tilpasningTenths
  let factorNat : Nat := factorInt.toNat
  roundHalfUp (regTenths * factorNat) 1000

/-- Verbatim official `tilpasningsprocent` sequence (2014–2026) in tenths of a percentage point,
    from `B20130104605` through `B20250105605`. -/
def tilpasning2014to2026 : List (Nat × Int) :=
  [ (2014, -2),   -- B20130104605 (/eli/lta/2013/1046): -0,2 %
    (2015, -5),   -- B20140094205 (/eli/lta/2014/942):  -0,5 %
    (2016, -6),   -- B20150098805 (/eli/lta/2015/988):  -0,6 %
    (2017,  2),   -- B20160113505 (/eli/lta/2016/1135): +0,2 %
    (2018,  2),   -- B20170101505 (/eli/lta/2017/1015): +0,2 %
    (2019,  2),   -- B20180105805 (/eli/lta/2018/1058): +0,2 %
    (2020,  2),   -- B20190085505 (/eli/lta/2019/855):  +0,2 %
    (2021,  3),   -- B20200121005 (/eli/lta/2020/1210): +0,3 %
    (2022, -8),   -- B20210171305 (/eli/lta/2021/1713): -0,8 %
    (2023, 10),   -- B20220120405 (/eli/lta/2022/1204): +1,0 %
    (2024, 15),   -- B20230110105 (/eli/lta/2023/1101): +1,5 %
    (2025, 19),   -- B20240098305 (/eli/lta/2024/983):  +1,9 %
    (2026, 28) ]  -- B20250105605 (/eli/lta/2025/1056): +2,8 %

/-- Compute the § 20 reguleringstal (in tenths) for a given year `2013 ≤ year ≤ 2026`
    by folding from `reguleringstal_2013 = 100.0` (`1000`, per § 20, stk. 3).
    Note: for inputs outside `[2013, 2026]`, this total helper clamps `< 2013` to `1000` and
    `> 2026` to `1373`; use `reguleringstalFor?` when explicit domain checking is required. -/
def reguleringstalFor (year : Nat) : Nat :=
  (tilpasning2014to2026.filter (fun p => p.1 ≤ year)).foldl
    (fun acc p => nextReguleringstal acc p.2) 1000

/-- Domain-checked § 20 reguleringstal lookup: returns `some R_year` for `2013 ≤ year ≤ 2026`
    and `none` outside the verified ministerial decree window `B20130104605`–`B20250105605`. -/
def reguleringstalFor? (year : Nat) : Option Nat :=
  if 2013 ≤ year ∧ year ≤ 2026 then some (reguleringstalFor year) else none

/-- Exact 2026 § 20 reguleringstal in tenths (`137.3 ↦ 1373`). -/
def reguleringstal2026 : Nat := reguleringstalFor 2026

/-- Kernel-verified derivation of the 2026 reguleringstal (`137,3`) from the 13 official decrees. -/
theorem reguleringstal2026_eq : reguleringstal2026 = 1373 := rfl

theorem reguleringstalFor?_2026 : reguleringstalFor? 2026 = some 1373 := rfl
theorem reguleringstalFor?_out_of_range (year : Nat) (h : year < 2013 ∨ 2026 < year) :
    reguleringstalFor? year = none := by
  unfold reguleringstalFor?
  rw [if_neg (by omega)]

theorem reguleringstal2025_eq : reguleringstalFor 2025 = 1310 := rfl
theorem reguleringstal2024_eq : reguleringstalFor 2024 = 1261 := rfl

/-- Personskatteloven § 20, stk. 2:
    `baseKr` (in 2010-niveau kroner) scaled by `regTenths / 1000`, rounded UP to the
    nearest krone amount divisible by 100: `ceil((baseKr * regTenths) / 100_000) * 100`. -/
def regulate20 (baseKr : Nat) (regTenths : Nat) : Nat :=
  let num := baseKr * regTenths
  let blocks := (num + 99999) / 100000
  blocks * 100

/-- Every § 20-regulated amount is guaranteed to be divisible by 100 kroner. -/
theorem regulate20_dvd_100 (baseKr regTenths : Nat) :
    100 ∣ regulate20 baseKr regTenths := by
  unfold regulate20
  exact Nat.dvd_mul_left 100 _

/-- `regulate20` is monotone non-decreasing in the base amount. -/
theorem regulate20_mono_base {b1 b2 : Nat} (h : b1 ≤ b2) (r : Nat) :
    regulate20 b1 r ≤ regulate20 b2 r := by
  unfold regulate20
  have hmul : b1 * r ≤ b2 * r := Nat.mul_le_mul_right r h
  have hdiv : (b1 * r + 99999) / 100000 ≤ (b2 * r + 99999) / 100000 :=
    Nat.div_le_div_right (by omega)
  exact Nat.mul_le_mul_right 100 hdiv

/-- `regulate20` is monotone non-decreasing in the reguleringstal. -/
theorem regulate20_mono_reg (b : Nat) {r1 r2 : Nat} (h : r1 ≤ r2) :
    regulate20 b r1 ≤ regulate20 b r2 := by
  unfold regulate20
  have hmul : b * r1 ≤ b * r2 := Nat.mul_le_mul_left b h
  have hdiv : (b * r1 + 99999) / 100000 ≤ (b * r2 + 99999) / 100000 :=
    Nat.div_le_div_right (by omega)
  exact Nat.mul_le_mul_right 100 hdiv

-- Statutory 2010-niveau base amounts (verbatim from A20210128429, A20230156430, A20240048230,
-- A20240169130, and A20250060329):
def basePersonfradrag2010   : Nat :=   39350  -- Personskatteloven § 10, stk. 1 (A20230156430)
def baseKapitalGr2010       : Nat :=   40000  -- Personskatteloven § 7, stk. 1  (A20240048230)
def baseMellemskatGr2010    : Nat :=  467000  -- Personskatteloven § 7, stk. 2  (A20240048230)
def baseTopskatGr2010       : Nat :=  566500  -- Personskatteloven § 7 a, stk. 2 (A20240048230)
def baseBoerneAftrapGr2010  : Nat :=  700000  -- Børneydelsesloven § 1 a, stk. 1 (A20250060329)
def baseToptopskatGr2010    : Nat := 1888300  -- Personskatteloven § 8, stk. 2  (A20240048230)
def baseAktieGr2026In2010   : Nat :=   57800  -- Personskatteloven § 8 a (A20240169130, for 2026)

-- Exact 2026 regulated thresholds derived directly from § 20:
def personfradrag2026   : Nat := regulate20 basePersonfradrag2010 reguleringstal2026
def kapitalGr2026       : Nat := regulate20 baseKapitalGr2010 reguleringstal2026
def mellemskatGr2026    : Nat := regulate20 baseMellemskatGr2010 reguleringstal2026
def topskatGr2026       : Nat := regulate20 baseTopskatGr2010 reguleringstal2026
def boerneAftrapGr2026  : Nat := regulate20 baseBoerneAftrapGr2010 reguleringstal2026
def toptopskatGr2026    : Nat := regulate20 baseToptopskatGr2010 reguleringstal2026
def aktieGr2026         : Nat := regulate20 baseAktieGr2026In2010 reguleringstal2026

-- Kernel-verified exact 2026 krone thresholds:
theorem personfradrag2026_eq  : personfradrag2026  =   54100 := rfl
theorem kapitalGr2026_eq      : kapitalGr2026      =   55000 := rfl
theorem mellemskatGr2026_eq   : mellemskatGr2026   =  641200 := rfl
theorem topskatGr2026_eq      : topskatGr2026      =  777900 := rfl
theorem boerneAftrapGr2026_eq : boerneAftrapGr2026 =  961100 := rfl
theorem toptopskatGr2026_eq   : toptopskatGr2026   = 2592700 := rfl
theorem aktieGr2026_eq        : aktieGr2026        =   79400 := rfl

/-- Exact statutory bracket ordering invariant for 2026:
    `personfradrag < mellemskat < topskat < børneydelse-aftrapning < toptopskat`. -/
theorem bracket_ordering_2026 :
    personfradrag2026 < mellemskatGr2026 ∧
    mellemskatGr2026 < topskatGr2026 ∧
    topskatGr2026 < boerneAftrapGr2026 ∧
    boerneAftrapGr2026 < toptopskatGr2026 := by
  decide

end DkRules.Indexation
