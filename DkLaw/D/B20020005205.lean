import DkLaw.Basic

namespace DkLaw.D.B20020005205
open DkLaw

def law : Law :=
  ⟨"B20020005205", "/eli/lta/2002/52", "BEKH",
   "Bekendtgørelse om valg af medlemmer til provstiudvalg på Færøerne i 2002", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020005205
