import DkLaw.Basic

namespace DkLaw.D.B20250102005
open DkLaw

def law : Law :=
  ⟨"B20250102005", "/eli/lta/2025/1020", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indlevering af betalingspåkrav efter kapitel 22 i retsplejelov for Grønland (forenklet inkassoproces)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250102005
