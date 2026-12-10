import DkLaw.Basic

namespace DkLaw.D.B19930054505
open DkLaw

def law : Law :=
  ⟨"B19930054505", "/eli/lta/1993/545", "BEKH",
   "Bekendtgørelse om ændring af lov for Færøerne om den offentlige sygeforsikring", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930054505
