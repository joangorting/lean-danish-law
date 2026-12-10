import DkLaw.Basic

namespace DkLaw.D.B20050004805
open DkLaw

def law : Law :=
  ⟨"B20050004805", "/eli/lta/2005/48", "BEKH",
   "Bekendtgørelse for Grønland om medlemshæftelse i gensidige forsikringsselskaber ved deltagelse i coassurancevirksomhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050004805
