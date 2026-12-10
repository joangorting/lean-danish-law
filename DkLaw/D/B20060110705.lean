import DkLaw.Basic

namespace DkLaw.D.B20060110705
open DkLaw

def law : Law :=
  ⟨"B20060110705", "/eli/lta/2006/1107", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fund af lavpatogen aviær influenza i Tjele", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060110705
