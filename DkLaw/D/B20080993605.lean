import DkLaw.Basic

namespace DkLaw.D.B20080993605
open DkLaw

def law : Law :=
  ⟨"B20080993605", "/eli/retsinfo/2008/9936", "BEKH",
   "Bestemmelser om ændring af BL 11-40, 1. udgave af 15. august 2003, Bestemmelser om flyvepladsreglement for flyvepladser drevet af Grønlands Lufthavnsvæsen BL 11-40 A (Udgave 2, 2. juni 2008)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080993605
