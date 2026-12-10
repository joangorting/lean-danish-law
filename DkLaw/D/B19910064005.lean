import DkLaw.Basic

namespace DkLaw.D.B19910064005
open DkLaw

def law : Law :=
  ⟨"B19910064005", "/eli/lta/1991/640", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområde (visse sager vedrørende statens uddannelsesstøtte)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910064005
