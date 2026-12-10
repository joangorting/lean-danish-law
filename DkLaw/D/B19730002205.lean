import DkLaw.Basic

namespace DkLaw.D.B19730002205
open DkLaw

def law : Law :=
  ⟨"B19730002205", "/eli/lta/1973/22", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende udsendte danske lektorer i udlandet og sager vedrørende universitetscenterbibliotekerne i Roskilde og Ålborg samt komm", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19730002205
