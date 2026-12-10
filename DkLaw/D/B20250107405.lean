import DkLaw.Basic

namespace DkLaw.D.B20250107405
open DkLaw

def law : Law :=
  ⟨"B20250107405", "/eli/lta/2025/1074", "BEKH",
   "Bekendtgørelse om indlevering af betalingspåkrav efter kapitel 22 i retsplejelov for Grønland (forenklet inkassoproces)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250107405
