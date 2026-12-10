import DkLaw.Basic

namespace DkLaw.D.B19950014503
open DkLaw

def law : Law :=
  ⟨"B19950014503", "/eli/lta/1995/145", "ANDH",
   "Anordning for Færøerne om ophævelse af anordning om visse forholdsregler mod Sydafrika", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950014503
