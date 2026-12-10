import DkLaw.Basic

namespace DkLaw.D.B20030946005
open DkLaw

def law : Law :=
  ⟨"B20030946005", "/eli/retsinfo/2003/9460", "BEKH",
   "Bestemmelser om flyvepladsreglement for flyvepladser drevet af Grønlands Lufthavnsvæsen (BL 11-40, Udgave 1, 15. august 2003)", "BL 11-40, 1. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030946005
