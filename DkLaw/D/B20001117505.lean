import DkLaw.Basic

namespace DkLaw.D.B20001117505
open DkLaw

def law : Law :=
  ⟨"B20001117505", "/eli/retsinfo/2000/11175", "BEKH",
   "Bestemmelser om bevis som fører af flyvemaskine, der anvendes til slæb af svæveplan", "BL 6-48, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20001117505
