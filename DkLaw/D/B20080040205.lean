import DkLaw.Basic

namespace DkLaw.D.B20080040205
open DkLaw

def law : Law :=
  ⟨"B20080040205", "/eli/lta/2008/402", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om anmeldelse af nye kemiske stoffer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080040205
