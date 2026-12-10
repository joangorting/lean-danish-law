import DkLaw.Basic

namespace DkLaw.D.B20150141105
open DkLaw

def law : Law :=
  ⟨"B20150141105", "/eli/lta/2015/1411", "BEKH",
   "Bekendtgørelse om tilstandsrapporters udformning og indhold m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150141105
