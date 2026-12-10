import DkLaw.Basic

namespace DkLaw.D.B20011199305
open DkLaw

def law : Law :=
  ⟨"B20011199305", "/eli/retsinfo/2001/11993", "BEKH",
   "Bestemmelser om ændring af BL 11-6, 1. udgave af 10. april 1992, Bestemmelser om flyvepladsreglement for Københavns Lufthavn, Roskilde", "BL 11-6 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20011199305
