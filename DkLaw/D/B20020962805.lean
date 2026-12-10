import DkLaw.Basic

namespace DkLaw.D.B20020962805
open DkLaw

def law : Law :=
  ⟨"B20020962805", "/eli/retsinfo/2002/9628", "BEKH",
   "Teknisk forskrift om ophævelse af forskrifter for konstruktion og afprøvning af magnetkompasser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020962805
