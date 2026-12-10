import DkLaw.Basic

namespace DkLaw.D.B20060018805
open DkLaw

def law : Law :=
  ⟨"B20060018805", "/eli/lta/2006/188", "BEKH",
   "Bekendtgørelse for Færøerne om forretningsorden for værdiansættelsesnævnet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060018805
