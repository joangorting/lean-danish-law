import DkLaw.Basic

namespace DkLaw.D.B20050016205
open DkLaw

def law : Law :=
  ⟨"B20050016205", "/eli/lta/2005/162", "BEKH",
   "Bekendtgørelse om fastsættelse af dagen for afholdelse af menighedsrådsvalg på Færøerne i november 2005", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050016205
