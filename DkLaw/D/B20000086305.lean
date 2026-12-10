import DkLaw.Basic

namespace DkLaw.D.B20000086305
open DkLaw

def law : Law :=
  ⟨"B20000086305", "/eli/lta/2000/863", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om en fællesordning (pool) for løntalsregulering af løbende ydelser", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000086305
