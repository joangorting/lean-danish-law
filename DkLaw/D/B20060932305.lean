import DkLaw.Basic

namespace DkLaw.D.B20060932305
open DkLaw

def law : Law :=
  ⟨"B20060932305", "/eli/retsinfo/2006/9323", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om oprettelse af beskyttelses- og overvågningszoner i forbindelse med højpatogen aviær influenza hos vilde fugle i Gråsten", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060932305
