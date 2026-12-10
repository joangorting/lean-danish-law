import DkLaw.Basic

namespace DkLaw.D.B20030021505
open DkLaw

def law : Law :=
  ⟨"B20030021505", "/eli/lta/2003/215", "BEKH",
   "Bekendtgørelse for Færøerne om oplysninger i investeringsforeningers og specialforeningers prospekter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030021505
