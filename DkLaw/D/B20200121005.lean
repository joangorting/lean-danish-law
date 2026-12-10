import DkLaw.Basic

namespace DkLaw.D.B20200121005
open DkLaw

def law : Law :=
  ⟨"B20200121005", "/eli/lta/2020/1210", "BEKH",
   "Bekendtgørelse om satsreguleringsprocenten, tilpasningsprocenten og satstilpasningsprocenten for finansåret 2021", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200121005
