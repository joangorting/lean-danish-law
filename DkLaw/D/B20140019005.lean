import DkLaw.Basic

namespace DkLaw.D.B20140019005
open DkLaw

def law : Law :=
  ⟨"B20140019005", "/eli/lta/2014/190", "BEKH",
   "Bekendtgørelse om ophævelse af visse bekendtgørelser udstedt i medfør af rørledningsloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140019005
