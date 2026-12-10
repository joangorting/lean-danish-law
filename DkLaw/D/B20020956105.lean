import DkLaw.Basic

namespace DkLaw.D.B20020956105
open DkLaw

def law : Law :=
  ⟨"B20020956105", "/eli/retsinfo/2002/9561", "BEKH",
   "Bestemmelser om indsigelse mod teoretiske prøver afholdt af Statens Luftfartsvæsen (BL 6-6, 1. udgave)", "BL 6-6, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020956105
