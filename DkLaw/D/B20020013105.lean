import DkLaw.Basic

namespace DkLaw.D.B20020013105
open DkLaw

def law : Law :=
  ⟨"B20020013105", "/eli/lta/2002/131", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forebyggelse af malaria blandt søfarende", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020013105
