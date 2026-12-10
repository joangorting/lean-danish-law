import DkLaw.Basic

namespace DkLaw.D.B19940088705
open DkLaw

def law : Law :=
  ⟨"B19940088705", "/eli/lta/1994/887", "BEKH",
   "Bekendtgørelse for Færøerne om Patentdirektoratets gebyrer for varemærker og fællesmærker", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940088705
