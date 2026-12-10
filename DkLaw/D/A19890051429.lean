import DkLaw.Basic

namespace DkLaw.D.A19890051429
open DkLaw

def law : Law :=
  ⟨"A19890051429", "/eli/lta/1989/514", "LBKH",
   "Bekendtgørelse af lov for Færøerne om den offentlige sygeforsikring", "Sygeforsikringslov for Færøerne",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19890051429
