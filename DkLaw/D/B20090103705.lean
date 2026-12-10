import DkLaw.Basic

namespace DkLaw.D.B20090103705
open DkLaw

def law : Law :=
  ⟨"B20090103705", "/eli/lta/2009/1037", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om tilskud til fælles initiativer inden for fiskeri- og akvakultursektoren", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090103705
