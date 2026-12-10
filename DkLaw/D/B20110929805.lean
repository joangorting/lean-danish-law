import DkLaw.Basic

namespace DkLaw.D.B20110929805
open DkLaw

def law : Law :=
  ⟨"B20110929805", "/eli/retsinfo/2011/9298", "BEKH",
   "Bestemmelser om godkendelse og drift af baner, der skal anvendes til starter med en banesynsvidde (RVR) mindre end 350 m og præcisionslandingsbaner kategori II og III", "BL 3-13, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110929805
