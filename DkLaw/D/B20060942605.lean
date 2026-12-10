import DkLaw.Basic

namespace DkLaw.D.B20060942605
open DkLaw

def law : Law :=
  ⟨"B20060942605", "/eli/retsinfo/2006/9426", "BEKH",
   "Bestemmelser om beplantning ved nyanlæg af veje i åbent land", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060942605
