import DkLaw.Basic

namespace DkLaw.D.B20040963805
open DkLaw

def law : Law :=
  ⟨"B20040963805", "/eli/retsinfo/2004/9638", "BEKH",
   "Bestemmelser om FIS- og FIS-elevcertifikat (BL 6-71, 5. udgave)", "BL 6-71, 5. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040963805
