import DkRules

/-!
# CLI Evaluator (`dkrules_eval`) for Exact Python Cross-Checking (Phase C)

Reads space-separated queries from stdin, strictly validates all numeric arguments (returning
`"ERR"` on any malformed integer — never silently defaulting to `0`), evaluates exact Core Lean 4
functions from `DkRules`, and prints exact integer outputs.

Line protocol (one query per line):
  `TAX <kommuneBps> <kirkeBps> <incomeKr>`
    -> `<totalTaxExact> <marginalRateBps> <effMellemBps> <taxWholeKrFloor>`
  `KAPITAL <kommuneBps> <incomeKr> <capitalKr>`
    -> `<kapitalMellemskatNetExact> <effMellemKapBps>`
  `CHILD <grossKr> <incomeKr> <aldersopsparingKr>`
    -> `<netBenefit2026WithAldersopsparingExact>`
  `GROSS_CHILD <year2025or2026> <shared01> <n0to2> <n3to6> <n7to14> <n15to17>`
    -> `<grossAnnualKr>`
  `BOLIG_SIKRING <year2003or2026> <modeNearest0Floor1> <u30_01> <exempt01> <rentKr> <areaSqm> <persons> <children> <incomeKr>`
    -> `<eligibleRentKr> <preCliffExact> <finalKr>`
  `BOLIG_YDELSE <year2003or2026> <modeNearest0Floor1> <rentKr> <areaSqm> <persons> <children> <incomeKr>`
    -> `<eligibleRentKr> <preCliffExact> <finalKr>`
  `COMBINED_2026 <kommuneBps> <kirkeBps> <grossChildKr> <rentKr> <areaSqm> <persons> <children> <incomeKr>`
    -> `<totalTaxExact> <netChildExact> <eligibleRentKr> <boligsikringFinalKr> <dispChildExact> <dispBoligExact>`
  `COUPLE_2026 <kommuneBps> <kirkeBps> <gross1> <gross2> <rentKr> <areaSqm> <persons> <children> <y1> <y2>`
    -> `<marriedTaxExact> <boligsikringFinalKr> <marriedDisposableExact>`
-/

open DkRules.Indexation
open DkRules.Personskat
open DkRules.Boerneydelse
open DkRules.Boligstoette
open DkRules.CombinedEMTR

def parseBool01 (s : String) : Option Bool :=
  match s with
  | "0" => some false
  | "1" => some true
  | _   => none

def parseRoundMode (s : String) : Option Round12Mode :=
  match s with
  | "0" => some .nearest
  | "1" => some .floor
  | "2" => some .ceil
  | _   => none

def parseSikringYear (s : String) : Option BoligsikringParams :=
  match s with
  | "2003" => some boligsikringParams2003Base
  | "2026" => some boligsikringParams2026
  | _      => none

def parseYdelseYear (s : String) : Option BoligydelseParams :=
  match s with
  | "2003" => some boligydelseParams2003Base
  | "2026" => some boligydelseParams2026
  | _      => none

def parseBenefitYear (s : String) : Option BenefitParams :=
  match s with
  | "2011" => some baseParams2011
  | "2025" => some benefitParams2025
  | "2026" => some benefitParams2026
  | _      => none

def handleLineOpt (line : String) : Option String := do
  let parts := (line.trimAscii.toString).splitOn " " |>.filter (fun s => !s.isEmpty)
  match parts with
  | ["TAX", komS, kirkeS, incS] =>
      let kom ← komS.toNat?
      let kirke ← kirkeS.toNat?
      let inc ← incS.toNat?
      let p := params2026 kom kirke
      let tot := totalPersonalTax p inc
      pure s!"{tot} {marginalTaxRateBps p inc} {effMellemPersBps p} {toWholeKrFloor tot}"
  | ["KAPITAL", komS, incS, kapS] =>
      let kom ← komS.toNat?
      let inc ← incS.toNat?
      let kap ← kapS.toNat?
      let p := params2026 kom 0
      pure s!"{kapitalMellemskatNet p inc kap} {effMellemKapBps p}"
  | ["CHILD", grossS, incS, alderS] =>
      let gross ← grossS.toNat?
      let inc ← incS.toNat?
      let alder ← alderS.toNat?
      pure s!"{netBenefitWithAldersopsparingExact boerneAftrapGr2026 200 gross inc alder}"
  | ["GROSS_CHILD", yrS, shS, n0S, n3S, n7S, n15S] =>
      let bp ← parseBenefitYear yrS
      let sh ← parseBool01 shS
      let n0 ← n0S.toNat?
      let n3 ← n3S.toNat?
      let n7 ← n7S.toNat?
      let n15 ← n15S.toNat?
      let kids := List.replicate n0 AgeBracket.age0to2 ++
                  List.replicate n3 AgeBracket.age3to6 ++
                  List.replicate n7 AgeBracket.age7to14 ++
                  List.replicate n15 AgeBracket.age15to17
      pure s!"{grossAnnualKr bp sh kids}"
  | ["BOLIG_SIKRING", yrS, modeS, u30S, exS, rentS, areaS, persS, childS, incS] =>
      let bp ← parseSikringYear yrS
      let mode ← parseRoundMode modeS
      let u30 ← parseBool01 u30S
      let ex ← parseBool01 exS
      let rent ← rentS.toNat?
      let area ← areaS.toNat?
      let pers ← persS.toNat?
      let ch ← childS.toNat?
      let inc ← incS.toNat?
      let elRent := eligibleRentKr bp.maxRentBaseKr rent area pers ch
      let pre := boligsikringPreCliffExact bp elRent ch inc u30 ex
      let fin := boligsikringFinalKr bp elRent ch inc mode u30 ex
      pure s!"{elRent} {pre} {fin}"
  | ["BOLIG_YDELSE", yrS, modeS, rentS, areaS, persS, childS, incS] =>
      let bp ← parseYdelseYear yrS
      let mode ← parseRoundMode modeS
      let rent ← rentS.toNat?
      let area ← areaS.toNat?
      let pers ← persS.toNat?
      let ch ← childS.toNat?
      let inc ← incS.toNat?
      let elRent := eligibleRentKr bp.maxRentBaseKr rent area pers ch
      let pre := boligydelsePreCliffExact bp elRent ch inc
      let fin := boligydelseFinalKr bp elRent ch inc mode
      pure s!"{elRent} {pre} {fin}"
  | ["COMBINED_2026", komS, kirkeS, grossS, rentS, areaS, persS, childS, incS] =>
      let kom ← komS.toNat?
      let kirke ← kirkeS.toNat?
      let gross ← grossS.toNat?
      let rent ← rentS.toNat?
      let area ← areaS.toNat?
      let pers ← persS.toNat?
      let ch ← childS.toNat?
      let inc ← incS.toNat?
      let p := params2026 kom kirke
      let tax := totalPersonalTax p inc
      let child := netBenefit2026Exact gross inc
      let elRent := eligibleRentKr boligsikringParams2026.maxRentBaseKr rent area pers ch
      let bolig := boligsikringFinalKr boligsikringParams2026 elRent ch inc .nearest
      let dispC := disposableTaxChild p boerneAftrapGr2026 gross inc
      let dispB := disposableTaxBoligsikring p boligsikringParams2026 elRent ch inc .nearest
      pure s!"{tax} {child} {elRent} {bolig} {dispC} {dispB}"
  | ["COUPLE_2026", komS, kirkeS, g1S, g2S, rentS, areaS, persS, childS, y1S, y2S] =>
      let kom ← komS.toNat?
      let kirke ← kirkeS.toNat?
      let g1 ← g1S.toNat?
      let g2 ← g2S.toNat?
      let rent ← rentS.toNat?
      let area ← areaS.toNat?
      let pers ← persS.toNat?
      let ch ← childS.toNat?
      let y1 ← y1S.toNat?
      let y2 ← y2S.toNat?
      let p := params2026 kom kirke
      let mtax := marriedCouplePersonalTax p y1 y2
      let elRent := eligibleRentKr boligsikringParams2026.maxRentBaseKr rent area pers ch
      let bolig := boligsikringFinalKr boligsikringParams2026 elRent ch (y1 + y2) .nearest
      let disp := marriedCoupleDisposable2026 p g1 g2 boligsikringParams2026 elRent ch y1 y2 .nearest
      pure s!"{mtax} {bolig} {disp}"
  | _ => none

def handleLine (line : String) : String :=
  (handleLineOpt line).getD "ERR"

def main : IO Unit := do
  let stdin ← IO.getStdin
  let content ← stdin.readToEnd
  let lines := content.splitOn "\n"
  for line in lines do
    if !line.trimAscii.toString.isEmpty then
      IO.println (handleLine line)
