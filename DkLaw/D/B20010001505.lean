import DkLaw.Basic

namespace DkLaw.D.B20010001505
open DkLaw

def law : Law :=
  ⟨"B20010001505", "/eli/lta/2001/15", "BEKH",
   "Bekendtgørelse af tillægsaftale af 28. september 2000 til den dansk-grønlandske dobbeltbeskatningsaftale", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010001505
