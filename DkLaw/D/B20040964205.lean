import DkLaw.Basic

namespace DkLaw.D.B20040964205
open DkLaw

def law : Law :=
  ⟨"B20040964205", "/eli/retsinfo/2004/9642", "BEKH",
   "Bestemmelser om praktisk uddannelse til FIS-certifikat m.m. (BL 6-97, 3. udgave)", "BL 6-97, 3. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040964205
