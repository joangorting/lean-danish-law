import DkLaw.Basic

namespace DkLaw.D.B20150117805
open DkLaw

def law : Law :=
  ⟨"B20150117805", "/eli/lta/2015/1178", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om nøgletal for statsbyggerier m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150117805
