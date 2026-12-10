import DkLaw.Basic

namespace DkLaw.D.B20091009505
open DkLaw

def law : Law :=
  ⟨"B20091009505", "/eli/retsinfo/2009/10095", "BEKH",
   "Bestemmelser om landbrugsflyvning", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20091009505
