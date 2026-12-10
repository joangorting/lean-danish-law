import DkLaw.Basic

namespace DkLaw.D.A20250064329
open DkLaw

def law : Law :=
  ⟨"A20250064329", "/eli/lta/2025/643", "LBKH",
   "Bekendtgørelse af lov om ekspropriationer under Trafikministeriet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"repealed", 0, []⟩ (.node .leaf "3" ⟨"repealed", 0, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20250064329
