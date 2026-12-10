import DkLaw.Basic

namespace DkLaw.D.B19990051405
open DkLaw

def law : Law :=
  ⟨"B19990051405", "/eli/lta/1999/514", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse vedrørende luftfartscertifikater", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990051405
