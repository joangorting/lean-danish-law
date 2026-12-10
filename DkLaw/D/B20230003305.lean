import DkLaw.Basic

namespace DkLaw.D.B20230003305
open DkLaw

def law : Law :=
  ⟨"B20230003305", "/eli/lta/2023/33", "BEKH",
   "Bekendtgørelse om betaling af gebyr ved tilladelse til anvendelse af kvægundtagelsen", "Kvæggebyrbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230003305
