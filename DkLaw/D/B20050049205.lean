import DkLaw.Basic

namespace DkLaw.D.B20050049205
open DkLaw

def law : Law :=
  ⟨"B20050049205", "/eli/lta/2005/492", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om opførelse af spejderhytter, skovbørnehaver og lignende byggeri i fredskov", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050049205
