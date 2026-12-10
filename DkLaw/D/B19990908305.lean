import DkLaw.Basic

namespace DkLaw.D.B19990908305
open DkLaw

def law : Law :=
  ⟨"B19990908305", "/eli/retsinfo/1999/9083", "BEKH",
   "Bestemmelser om charterflyvning og taxaflyvning til/fra Danmark", "BL 10-1, 7. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990908305
