import DkLaw.Basic

namespace DkLaw.D.B20220959405
open DkLaw

def law : Law :=
  ⟨"B20220959405", "/eli/retsinfo/2022/9594", "BEKH",
   "BL 3-4 Bestemmelser om vurdering og rapportering af baneoverfladetilstanden i henhold til det globale rapporteringsformat (GRF) på IMC-flyvepladser, der er åbne for offentligheden (1. udgave af 31. ma", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220959405
