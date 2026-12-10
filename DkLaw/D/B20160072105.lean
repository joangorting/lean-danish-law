import DkLaw.Basic

namespace DkLaw.D.B20160072105
open DkLaw

def law : Law :=
  ⟨"B20160072105", "/eli/lta/2016/721", "BEKH",
   "Bekendtgørelse om normalvedtægter for en selvejende almen ældreboliginstitution", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20160072105
