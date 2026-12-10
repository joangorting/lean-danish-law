import DkLaw.Basic

namespace DkLaw.D.B20060927205
open DkLaw

def law : Law :=
  ⟨"B20060927205", "/eli/retsinfo/2006/9272", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om oprettelse af beskyttelses- og overvågningszoner i forbindelse med højpatogen aviær influenza hos vilde fugle ved Hornbæk", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060927205
