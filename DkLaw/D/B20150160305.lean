import DkLaw.Basic

namespace DkLaw.D.B20150160305
open DkLaw

def law : Law :=
  ⟨"B20150160305", "/eli/lta/2015/1603", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om eftersyn af ventilations- og klimaanlæg i bygninger", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20150160305
