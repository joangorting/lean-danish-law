import DkLaw.Basic

namespace DkLaw.D.B20250136705
open DkLaw

def law : Law :=
  ⟨"B20250136705", "/eli/lta/2025/1367", "BEKH",
   "Bekendtgørelse om visse flytninger af registrerede heste uden ledsagelse af dyresundhedscertifikat", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250136705
