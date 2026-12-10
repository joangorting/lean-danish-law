import DkLaw.Basic

namespace DkLaw.D.B20020093305
open DkLaw

def law : Law :=
  ⟨"B20020093305", "/eli/lta/2002/933", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om mærkning og kontrol af motorbenzin med indhold af erstatningsbrændstoffer (alkoholer og ætere)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020093305
