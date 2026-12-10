import DkLaw.Basic

namespace DkLaw.D.B20230147705
open DkLaw

def law : Law :=
  ⟨"B20230147705", "/eli/lta/2023/1477", "BEKH",
   "Bekendtgørelse for Grønland om anvendelse af lov om sikkerhed til søs på udenlandske skibe", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230147705
