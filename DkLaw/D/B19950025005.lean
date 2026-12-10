import DkLaw.Basic

namespace DkLaw.D.B19950025005
open DkLaw

def law : Law :=
  ⟨"B19950025005", "/eli/lta/1995/250", "BEKH",
   "Bekendtgørelse for Grønland om anmeldelse af husdyrsygdomme", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950025005
