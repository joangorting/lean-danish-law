import DkLaw.Basic

namespace DkLaw.D.B20010094705
open DkLaw

def law : Law :=
  ⟨"B20010094705", "/eli/lta/2001/947", "BEKH",
   "Bekendtgørelse om ophævelse af lov om statsgaranti og ydelsestilskud ved lån til yngre jordbrugere", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010094705
