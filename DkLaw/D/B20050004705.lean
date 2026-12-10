import DkLaw.Basic

namespace DkLaw.D.B20050004705
open DkLaw

def law : Law :=
  ⟨"B20050004705", "/eli/lta/2005/47", "BEKH",
   "Bekendtgørelse fir Grønland om minimumsbetingelser for forsikringsselskabers tegning af bygningsbrandforsikring", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050004705
