import DkLaw.Basic

namespace DkLaw.D.B19960024705
open DkLaw

def law : Law :=
  ⟨"B19960024705", "/eli/lta/1996/247", "BEKH",
   "Bekendtgørelse af tillægsaftale af 17. november 1995 til den dansk-grønlandske dobbeltbeskatningsaftale", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960024705
