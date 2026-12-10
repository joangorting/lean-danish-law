import DkLaw.Basic

namespace DkLaw.D.B19920043705
open DkLaw

def law : Law :=
  ⟨"B19920043705", "/eli/lta/1992/437", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om gebyr for anmeldelser og tilladelser efter lov om private registre m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920043705
