import DkLaw.Basic

namespace DkLaw.D.B19900023805
open DkLaw

def law : Law :=
  ⟨"B19900023805", "/eli/lta/1990/238", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om bemyndigelse til nedsættelser i DSBs takster for befordring", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900023805
