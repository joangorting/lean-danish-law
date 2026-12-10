import DkLaw.Basic

namespace DkLaw.D.B18970001005
open DkLaw

def law : Law :=
  ⟨"B18970001005", "/eli/lta/1897/10", "BEKH",
   "Bekendtgørelse angaaende nogle Forandringer i den almindelige Gudstjeneste paa Søn- og Helligdage", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18970001005
