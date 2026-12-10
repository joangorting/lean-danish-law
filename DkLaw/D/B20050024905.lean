import DkLaw.Basic

namespace DkLaw.D.B20050024905
open DkLaw

def law : Law :=
  ⟨"B20050024905", "/eli/lta/2005/249", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Tempo-100-godkendelse af busser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050024905
