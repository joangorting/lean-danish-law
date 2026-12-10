import DkLaw.Basic

namespace DkLaw.D.B19720012905
open DkLaw

def law : Law :=
  ⟨"B19720012905", "/eli/lta/1972/129", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Administrationen af Grønlands Radio og filmudlejningsvirksomheden i Grønland samt administrationen af de grønlandske biblioteker)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19720012905
