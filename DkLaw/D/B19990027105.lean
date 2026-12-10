import DkLaw.Basic

namespace DkLaw.D.B19990027105
open DkLaw

def law : Law :=
  ⟨"B19990027105", "/eli/lta/1999/271", "BEKH",
   "Bekendtgørelse af tillægsaftale af 5. november 1998 til den dansk-grønlandske dobbeltbeskatningsaftale", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990027105
