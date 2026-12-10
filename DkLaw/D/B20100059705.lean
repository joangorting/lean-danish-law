import DkLaw.Basic

namespace DkLaw.D.B20100059705
open DkLaw

def law : Law :=
  ⟨"B20100059705", "/eli/lta/2010/597", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om fakturering af reparationsarbejde for husholdningsapparater til elektricitet og gas", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100059705
