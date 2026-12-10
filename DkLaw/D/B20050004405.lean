import DkLaw.Basic

namespace DkLaw.D.B20050004405
open DkLaw

def law : Law :=
  ⟨"B20050004405", "/eli/lta/2005/44", "BEKH",
   "Bekendtgørelse af tillægsaftale af 17. juni 2004 til den dansk-grønlandske dobbeltbeskatningsaftale", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050004405
