import DkLaw.Basic

namespace DkLaw.D.B19950017005
open DkLaw

def law : Law :=
  ⟨"B19950017005", "/eli/lta/1995/170", "BEKH",
   "Bekendtgørelse for Færøerne om skibsbøger", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950017005
