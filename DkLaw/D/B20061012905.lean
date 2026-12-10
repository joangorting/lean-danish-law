import DkLaw.Basic

namespace DkLaw.D.B20061012905
open DkLaw

def law : Law :=
  ⟨"B20061012905", "/eli/retsinfo/2006/10129", "BEKH",
   "Bestemmelser om driftsstatistik (BL 1-11, 2. udgave)", "BL 1-11, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20061012905
