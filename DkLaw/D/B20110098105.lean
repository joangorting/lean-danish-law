import DkLaw.Basic

namespace DkLaw.D.B20110098105
open DkLaw

def law : Law :=
  ⟨"B20110098105", "/eli/lta/2011/981", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod udførsel af visse levende dyr til Bulgarien", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110098105
