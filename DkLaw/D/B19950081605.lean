import DkLaw.Basic

namespace DkLaw.D.B19950081605
open DkLaw

def law : Law :=
  ⟨"B19950081605", "/eli/lta/1995/816", "BEKH",
   "Bekendtgørelse af aftale i henhold til artikel 24 i den dansk-grønlandske dobbeltbeskatningsaftale", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950081605
