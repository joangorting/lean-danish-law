import DkLaw.Basic

namespace DkLaw.D.B19961792905
open DkLaw

def law : Law :=
  ⟨"B19961792905", "/eli/retsinfo/1996/17929", "BEKH",
   "Bestemmelser om flyvetelefonistbevis/certifikat", "BL 6-62",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19961792905
