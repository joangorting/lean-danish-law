import DkLaw.Basic

namespace DkLaw.D.B20040056105
open DkLaw

def law : Law :=
  ⟨"B20040056105", "/eli/lta/2004/561", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kommuners og amtskommuners adgang til at yde tilskud til bedriftssundhedstjenester", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040056105
