import DkLaw.Basic

namespace DkLaw.D.B20250053005
open DkLaw

def law : Law :=
  ⟨"B20250053005", "/eli/lta/2025/530", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anvendelse af internationale regnskabsstandarder for virksomheder omfattet af lov om finansiel virksomhed og lov om forsikringsvirksomhed (IFRS-bekendt", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250053005
