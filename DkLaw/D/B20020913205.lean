import DkLaw.Basic

namespace DkLaw.D.B20020913205
open DkLaw

def law : Law :=
  ⟨"B20020913205", "/eli/retsinfo/2002/9132", "BEKH",
   "Bestemmelser om ændring af BL 5-42 (BL 5-42 A, 2. udgave)", "BL 5-42A, 2. udgave",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020913205
