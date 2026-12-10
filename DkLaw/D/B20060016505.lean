import DkLaw.Basic

namespace DkLaw.D.B20060016505
open DkLaw

def law : Law :=
  ⟨"B20060016505", "/eli/lta/2006/165", "BEKH",
   "Bekendtgørelse for Færøerne om investeringsforeningers, specialforeningers og fåmandsforeningers anvendelse af afledte finansielle instrumenter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060016505
