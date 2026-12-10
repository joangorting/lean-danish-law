import DkLaw.Basic

namespace DkLaw.D.B20120046605
open DkLaw

def law : Law :=
  ⟨"B20120046605", "/eli/lta/2012/466", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om arbejdsløshedsforsikring ved arbejde mv. inden for EØS og i det øvrige udland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120046605
