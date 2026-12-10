import DkLaw.Basic

namespace DkLaw.D.B20091009005
open DkLaw

def law : Law :=
  ⟨"B20091009005", "/eli/retsinfo/2009/10090", "BEKH",
   "Bestemmelser om ledningsinspektion udført fra helikopter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20091009005
