import DkLaw.Basic

namespace DkLaw.D.B20240011905
open DkLaw

def law : Law :=
  ⟨"B20240011905", "/eli/lta/2024/119", "BEKH",
   "Bekendtgørelse om adgang til Danmarks Eksport- og Investeringsfonds produkter og ydelser på Færøerne og i Grønland", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240011905
