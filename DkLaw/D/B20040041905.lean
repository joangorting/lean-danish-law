import DkLaw.Basic

namespace DkLaw.D.B20040041905
open DkLaw

def law : Law :=
  ⟨"B20040041905", "/eli/lta/2004/419", "BEKH",
   "Bekendtgørelse for Færøerne om akkreditering til certificering af miljøstyringssystemer og til miljøverifikation", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040041905
