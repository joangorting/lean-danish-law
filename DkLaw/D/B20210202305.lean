import DkLaw.Basic

namespace DkLaw.D.B20210202305
open DkLaw

def law : Law :=
  ⟨"B20210202305", "/eli/lta/2021/2023", "BEKH",
   "Bekendtgørelse om regnskabsreglement og konkurrenceretlige vilkår for privatbanerne", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210202305
