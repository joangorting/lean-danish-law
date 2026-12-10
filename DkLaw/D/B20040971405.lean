import DkLaw.Basic

namespace DkLaw.D.B20040971405
open DkLaw

def law : Law :=
  ⟨"B20040971405", "/eli/retsinfo/2004/9714", "BEKH",
   "Bestemmelser om ophævelse af bestemmelser om flyvemekanikercertifikat, M-certifikat, grunduddannelse (BL 6-92, 2. udgave)", "BL 6-92, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040971405
