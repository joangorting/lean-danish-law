import DkLaw.Basic

namespace DkLaw.D.B20020962305
open DkLaw

def law : Law :=
  ⟨"B20020962305", "/eli/retsinfo/2002/9623", "BEKH",
   "Bestemmelser om ophævelse af bestemmelser om internationale lufthavne/flyvepladser (BL 3-29, 2. udgave)", "BL 3-296, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020962305
