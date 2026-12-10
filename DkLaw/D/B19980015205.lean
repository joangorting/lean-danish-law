import DkLaw.Basic

namespace DkLaw.D.B19980015205
open DkLaw

def law : Law :=
  ⟨"B19980015205", "/eli/lta/1998/152", "BEKH",
   "Bekendtgørelse af to tillægsaftaler af 31. august 1997 til den dansk-grønlandske dobbeltbeskatningsaftale", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980015205
