import DkLaw.Basic

namespace DkLaw.D.B20100127105
open DkLaw

def law : Law :=
  ⟨"B20100127105", "/eli/lta/2010/1271", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om aflæggelse af regnskab for sygehusapoteker", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100127105
