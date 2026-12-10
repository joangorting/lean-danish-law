import DkLaw.Basic

namespace DkLaw.D.B20100146305
open DkLaw

def law : Law :=
  ⟨"B20100146305", "/eli/lta/2010/1463", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til fremme af produktion og afsætning af økologiske fødevarer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100146305
