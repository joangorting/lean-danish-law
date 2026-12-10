import DkLaw.Basic

namespace DkLaw.D.B20030022005
open DkLaw

def law : Law :=
  ⟨"B20030022005", "/eli/lta/2003/220", "BEKH",
   "Bekendtgørelse for Færøerne om investeringsforeningers og specialforeningers anvendelse af afledte finansielle instrumenter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030022005
