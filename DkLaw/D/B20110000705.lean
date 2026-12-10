import DkLaw.Basic

namespace DkLaw.D.B20110000705
open DkLaw

def law : Law :=
  ⟨"B20110000705", "/eli/lta/2011/7", "BEKH",
   "Bekendtgørelse om kritisk europæisk infrastruktur på vejområdet (EPCIP-direktivet)", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110000705
