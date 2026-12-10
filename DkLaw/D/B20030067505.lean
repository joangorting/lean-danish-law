import DkLaw.Basic

namespace DkLaw.D.B20030067505
open DkLaw

def law : Law :=
  ⟨"B20030067505", "/eli/lta/2003/675", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forretningsorden for Bivirkningsnævnet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030067505
