import DkLaw.Basic

namespace DkLaw.D.B19960027705
open DkLaw

def law : Law :=
  ⟨"B19960027705", "/eli/lta/1996/277", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om pensionskassevirksomhed under lov om forsikringsvirksomhed", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960027705
