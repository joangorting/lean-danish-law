import DkLaw.Basic

namespace DkLaw.D.B20040041705
open DkLaw

def law : Law :=
  ⟨"B20040041705", "/eli/lta/2004/417", "BEKH",
   "Bekendtgørelse for Færøerne om kontrol med måling af fjernvarme i afregningsøjemed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040041705
