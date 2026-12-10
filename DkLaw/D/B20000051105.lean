import DkLaw.Basic

namespace DkLaw.D.B20000051105
open DkLaw

def law : Law :=
  ⟨"B20000051105", "/eli/lta/2000/511", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførsel af dyriske produkter og madrester", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000051105
