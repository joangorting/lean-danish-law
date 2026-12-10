import DkLaw.Basic

namespace DkLaw.D.B20030023805
open DkLaw

def law : Law :=
  ⟨"B20030023805", "/eli/lta/2003/238", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til bygning af fiskerfartøjer", "Nybygningsbekendtgørelsen",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030023805
