import DkLaw.Basic

namespace DkLaw.D.B19980066805
open DkLaw

def law : Law :=
  ⟨"B19980066805", "/eli/lta/1998/668", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til bygning af fiskefartøjer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980066805
