import DkLaw.Basic

namespace DkLaw.D.B20230168705
open DkLaw

def law : Law :=
  ⟨"B20230168705", "/eli/lta/2023/1687", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om betaling for opgaver forbundet med kontrol m.m. med forstligt formeringsmateriale", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230168705
