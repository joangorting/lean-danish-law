import DkLaw.Basic

namespace DkLaw.D.B20100032705
open DkLaw

def law : Law :=
  ⟨"B20100032705", "/eli/lta/2010/327", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fund af lavpatogen aviær influenza i Fuglebjerg", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100032705
