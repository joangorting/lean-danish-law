import DkLaw.Basic

namespace DkLaw.D.B20240155205
open DkLaw

def law : Law :=
  ⟨"B20240155205", "/eli/lta/2024/1552", "BEKH",
   "Bekendtgørelse om medlemshæftelse i gensidige forsikringsselskaber ved deltagelse i coassurancevirksomhed", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240155205
