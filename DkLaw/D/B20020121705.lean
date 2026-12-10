import DkLaw.Basic

namespace DkLaw.D.B20020121705
open DkLaw

def law : Law :=
  ⟨"B20020121705", "/eli/lta/2002/1217", "BEKH",
   "Bekendtgørelse af aftale af 14. juni 2001 mellem de kompetente myndigheder og tillægsaftale af 12. juni 2002 til den dansk-grønlandske dobbeltbeskatningsaftale", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020121705
