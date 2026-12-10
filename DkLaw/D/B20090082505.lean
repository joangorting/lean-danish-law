import DkLaw.Basic

namespace DkLaw.D.B20090082505
open DkLaw

def law : Law :=
  ⟨"B20090082505", "/eli/lta/2009/825", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om midlertidig påtegning på pantebreve med pant i fast ejendom", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090082505
