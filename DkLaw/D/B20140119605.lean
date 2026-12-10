import DkLaw.Basic

namespace DkLaw.D.B20140119605
open DkLaw

def law : Law :=
  ⟨"B20140119605", "/eli/lta/2014/1196", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om betegnelse m.v. af færdigpakkede ærter og færdigpakkede levnedsmidler, hvori ærter udgør en betydende del af varen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140119605
