import DkLaw.Basic

namespace DkLaw.D.B20040944205
open DkLaw

def law : Law :=
  ⟨"B20040944205", "/eli/retsinfo/2004/9442", "BEKH",
   "Bestemmelser om ændring af BL 11-3, 1. udgave af 2. januar 1992, Bestemmelser om flybepladsreglement for Odense Lufthavn BL 11-3 A Udgave 1, 28. juli 2004", "BL 11-3 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040944205
