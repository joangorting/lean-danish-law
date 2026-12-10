import DkLaw.Basic

namespace DkLaw.D.B19920070805
open DkLaw

def law : Law :=
  ⟨"B19920070805", "/eli/lta/1992/708", "BEKH",
   "Bekendtgørelse om ordensreglement for flyvepladser i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920070805
