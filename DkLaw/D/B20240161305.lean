import DkLaw.Basic

namespace DkLaw.D.B20240161305
open DkLaw

def law : Law :=
  ⟨"B20240161305", "/eli/lta/2024/1613", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelser om Dansk Vækstkapital I, Dansk Vækstkapital II og Dansk Vækstkapital III i medfør af lov om Danmarks Eksport- og Investeringsfond", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240161305
