import DkLaw.Basic

namespace DkLaw.D.B19950074005
open DkLaw

def law : Law :=
  ⟨"B19950074005", "/eli/lta/1995/740", "BEKH",
   "Bekendtgørelse for Færøerne om Landslægens virksomhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950074005
