import DkLaw.Basic

namespace DkLaw.D.B19790045905
open DkLaw

def law : Law :=
  ⟨"B19790045905", "/eli/lta/1979/459", "BEKH",
   "Bekendtgørelse om ændringer i ministeriernes forretningsområder (Sager vedrørende uddannelsen til børneforsorgspædagog og omsorgspædagog samt den videregående uddannelse på Socialpædagogisk Højskole)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19790045905
