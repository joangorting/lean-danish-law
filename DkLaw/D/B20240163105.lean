import DkLaw.Basic

namespace DkLaw.D.B20240163105
open DkLaw

def law : Law :=
  ⟨"B20240163105", "/eli/lta/2024/1631", "BEKH",
   "Bekendtgørelse om godkendelse af vedtægt for Det Danske Advokatsamfund", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240163105
