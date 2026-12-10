import DkLaw.Basic

namespace DkLaw.D.B19880044505
open DkLaw

def law : Law :=
  ⟨"B19880044505", "/eli/lta/1988/445", "BEKH",
   "Bekendtgørelse for Færøerne om administrative forskrifter vedrørende advokater", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880044505
