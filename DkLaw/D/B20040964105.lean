import DkLaw.Basic

namespace DkLaw.D.B20040964105
open DkLaw

def law : Law :=
  ⟨"B20040964105", "/eli/retsinfo/2004/9641", "BEKH",
   "Bestemmelser om teoretisk uddannelse til FIS-elev-certifikat m.m. (BL 6-96, 4. udgave)", "BL 6-96, 4. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040964105
