import DkLaw.Basic

namespace DkLaw.D.B20080045405
open DkLaw

def law : Law :=
  ⟨"B20080045405", "/eli/lta/2008/454", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fund af lavpatogen aviær influenza øst for Stenstrup", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080045405
