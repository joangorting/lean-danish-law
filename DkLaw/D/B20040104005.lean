import DkLaw.Basic

namespace DkLaw.D.B20040104005
open DkLaw

def law : Law :=
  ⟨"B20040104005", "/eli/lta/2004/1040", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om besættelse af statslige og kommunale ledende dyrlægestillinger", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040104005
