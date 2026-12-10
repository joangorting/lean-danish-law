import DkLaw.Basic

namespace DkLaw.D.B19940048905
open DkLaw

def law : Law :=
  ⟨"B19940048905", "/eli/lta/1994/489", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om afgift ved landing af ål", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940048905
