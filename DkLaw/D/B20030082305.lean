import DkLaw.Basic

namespace DkLaw.D.B20030082305
open DkLaw

def law : Law :=
  ⟨"B20030082305", "/eli/lta/2003/823", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførsel af stjerneanis fra tredjelande", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030082305
