import DkLaw.Basic

namespace DkLaw.D.B20030072205
open DkLaw

def law : Law :=
  ⟨"B20030072205", "/eli/lta/2003/722", "BEKH",
   "Bekendtgørelse for Grønland om forhøjelse af ansvars- og erstatningsgrænserne for olieforurening fra skibe", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030072205
