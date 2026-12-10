import DkLaw.Basic

namespace DkLaw.D.B19790056405
open DkLaw

def law : Law :=
  ⟨"B19790056405", "/eli/lta/1979/564", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende undervisningen af klienter under åndssvageforsorgen og den øvrige særforsorg samt særforsorgens sygehuslignende funkti", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19790056405
