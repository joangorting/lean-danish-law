import DkLaw.Basic

namespace DkLaw.D.B20040966205
open DkLaw

def law : Law :=
  ⟨"B20040966205", "/eli/retsinfo/2004/9662", "BEKH",
   "Bestemmelser om dragefly og glideskærme BL 9-5, 4. udgave", "BL 9-5, 4. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040966205
