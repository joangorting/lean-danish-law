import DkLaw.Basic

namespace DkLaw.D.B20240004505
open DkLaw

def law : Law :=
  ⟨"B20240004505", "/eli/lta/2024/45", "BEKH",
   "Bekendtgørelse om det kongelige navnetræk", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240004505
