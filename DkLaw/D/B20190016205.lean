import DkLaw.Basic

namespace DkLaw.D.B20190016205
open DkLaw

def law : Law :=
  ⟨"B20190016205", "/eli/lta/2019/162", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser på Økonomi- og Indenrigsministeriets område", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20190016205
