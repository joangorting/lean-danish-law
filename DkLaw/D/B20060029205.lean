import DkLaw.Basic

namespace DkLaw.D.B20060029205
open DkLaw

def law : Law :=
  ⟨"B20060029205", "/eli/lta/2006/292", "BEKH",
   "Bekendtgørelse for Færøerne om Garantifonden for indskydere og investorer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060029205
