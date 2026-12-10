import DkLaw.Basic

namespace DkLaw.D.B20260114405
open DkLaw

def law : Law :=
  ⟨"B20260114405", "/eli/lta/2026/1144", "BEKH",
   "Bekendtgørelse om flygtninge og andres betaling for ophold i midlertidige indkvarteringer og opholdssteder i 2027", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260114405
