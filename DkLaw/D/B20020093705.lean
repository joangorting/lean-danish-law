import DkLaw.Basic

namespace DkLaw.D.B20020093705
open DkLaw

def law : Law :=
  ⟨"B20020093705", "/eli/lta/2002/937", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om skibsofficerers tjeneste- og ansvarsområde om bord i skibe", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020093705
