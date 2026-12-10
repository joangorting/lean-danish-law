import DkLaw.Basic

namespace DkLaw.D.B19931706605
open DkLaw

def law : Law :=
  ⟨"B19931706605", "/eli/retsinfo/1993/17066", "BEKH",
   "Bestemmelser om helikopter flyvning hængende last", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19931706605
