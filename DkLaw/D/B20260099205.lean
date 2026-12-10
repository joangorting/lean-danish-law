import DkLaw.Basic

namespace DkLaw.D.B20260099205
open DkLaw

def law : Law :=
  ⟨"B20260099205", "/eli/lta/2026/992", "BEKH",
   "Bekendtgørelse om ibrugtagning af domstolenes skifteportal", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260099205
