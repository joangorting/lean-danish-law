import DkLaw.Basic

namespace DkLaw.D.B20070155905
open DkLaw

def law : Law :=
  ⟨"B20070155905", "/eli/lta/2007/1559", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om ventetiden for adgang til ydelser efter lov om offentlig sygesikring", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070155905
