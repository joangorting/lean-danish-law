import DkLaw.Basic

namespace DkLaw.D.B20090120505
open DkLaw

def law : Law :=
  ⟨"B20090120505", "/eli/lta/2009/1205", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om begrænsning af udledning af svovldioxid og kvælstofoxider fra kraftværker", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090120505
