import DkLaw.Basic

namespace DkLaw.D.B20000017805
open DkLaw

def law : Law :=
  ⟨"B20000017805", "/eli/lta/2000/178", "BEKH",
   "Bekendtgørelse om forretningsorden for Det Grønlandske Pressenævn", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000017805
