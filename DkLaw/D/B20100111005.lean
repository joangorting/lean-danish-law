import DkLaw.Basic

namespace DkLaw.D.B20100111005
open DkLaw

def law : Law :=
  ⟨"B20100111005", "/eli/lta/2010/1110", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om opretholdelse af besætningsdata i handelsskibe og fiskeskibe", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100111005
