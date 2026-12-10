import DkLaw.Basic

namespace DkLaw.D.B20020915505
open DkLaw

def law : Law :=
  ⟨"B20020915505", "/eli/retsinfo/2002/9155", "BEKH",
   "Bestemmelser om ændring af BL 11-7, 1. udgave af 14. september 1993, Bestemmelser om flyvepladsreglement for Billund Lufthavn Udgave 1, 15. april 2002", "BL 11-7 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020915505
