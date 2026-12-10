import DkLaw.Basic

namespace DkLaw.D.B20060113305
open DkLaw

def law : Law :=
  ⟨"B20060113305", "/eli/lta/2006/1133", "BEKH",
   "Bekendtgørelse for Grønland om mikrobiologiske kriterier for fødevarer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060113305
