import DkLaw.Basic

namespace DkLaw.D.B20060016705
open DkLaw

def law : Law :=
  ⟨"B20060016705", "/eli/lta/2006/167", "BEKH",
   "Bekendtgørelse for Færøerne om erhvervsudviklingsforeningers informationspligt", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060016705
