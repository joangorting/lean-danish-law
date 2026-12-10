import DkLaw.Basic

namespace DkLaw.D.B20250933905
open DkLaw

def law : Law :=
  ⟨"B20250933905", "/eli/retsinfo/2025/9339", "BEKH",
   "BL 3-4 A Bestemmelser om ændring af BL 3-4, Bestemmelser om vurdering og rapportering af baneoverfladetilstanden i henhold til det globale rapporteringsformat (GRF) på IMC-flyvepladser, der er åbne fo", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250933905
