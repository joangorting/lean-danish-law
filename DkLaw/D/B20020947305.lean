import DkLaw.Basic

namespace DkLaw.D.B20020947305
open DkLaw

def law : Law :=
  ⟨"B20020947305", "/eli/retsinfo/2002/9473", "BEKH",
   "Bestemmelser om ændring af BL 11-10, 1. udgave af 4. maj 1994, Bestemmelser om flyvepladsreglement for Sønderborg Lufthavn (BL 11-10 A, 1. udgave)", "BL 11-10 A, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020947305
