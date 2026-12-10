import DkLaw.Basic

namespace DkLaw.D.B20000082205
open DkLaw

def law : Law :=
  ⟨"B20000082205", "/eli/lta/2000/822", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anmeldelse af svejseelektroder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000082205
