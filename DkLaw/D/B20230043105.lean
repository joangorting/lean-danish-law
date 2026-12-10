import DkLaw.Basic

namespace DkLaw.D.B20230043105
open DkLaw

def law : Law :=
  ⟨"B20230043105", "/eli/lta/2023/431", "BEKH",
   "Bekendtgørelse om transaktioner omfattet af fast track-ordning for hvidvaskunderretning", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230043105
