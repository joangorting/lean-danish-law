import DkLaw.Basic

namespace DkLaw.D.B19901704505
open DkLaw

def law : Law :=
  ⟨"B19901704505", "/eli/retsinfo/1990/17045", "BEKH",
   "Bestemmelser om rundflyvningsflyvepladser, flyvemaskine", "BL 3-22, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19901704505
