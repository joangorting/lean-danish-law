import DkLaw.Basic

namespace DkLaw.D.B20050007205
open DkLaw

def law : Law :=
  ⟨"B20050007205", "/eli/lta/2005/72", "BEKH",
   "Bekendtgørelse for Grønland om anvendelse af radiofrekvenser med tilladelse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050007205
