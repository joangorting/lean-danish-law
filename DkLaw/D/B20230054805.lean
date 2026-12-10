import DkLaw.Basic

namespace DkLaw.D.B20230054805
open DkLaw

def law : Law :=
  ⟨"B20230054805", "/eli/lta/2023/548", "BEKH",
   "Bekendtgørelse om Håndbog for Energikonsulenter (HB2023)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230054805
