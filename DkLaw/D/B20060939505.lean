import DkLaw.Basic

namespace DkLaw.D.B20060939505
open DkLaw

def law : Law :=
  ⟨"B20060939505", "/eli/retsinfo/2006/9395", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om oprettelse af beskyttelses- og overvågningszoner samt område A og B i forbindelse med fund af højpatogen aviær influenza hos fjerkræ i Hundslev på Fyn", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060939505
