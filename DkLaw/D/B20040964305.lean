import DkLaw.Basic

namespace DkLaw.D.B20040964305
open DkLaw

def law : Law :=
  ⟨"B20040964305", "/eli/retsinfo/2004/9643", "BEKH",
   "Bestemmelser om godkendte personer ved ATS-uddannelser (BL 6-99, 1. udgave)", "BL 6-99, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040964305
