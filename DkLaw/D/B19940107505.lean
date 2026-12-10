import DkLaw.Basic

namespace DkLaw.D.B19940107505
open DkLaw

def law : Law :=
  ⟨"B19940107505", "/eli/lta/1994/1075", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om undersøgelse for forekomst af salmonellainfektion blandt rugeægsproducerende høns", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940107505
