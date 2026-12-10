import DkLaw.Basic

namespace DkLaw.D.B19970075705
open DkLaw

def law : Law :=
  ⟨"B19970075705", "/eli/lta/1997/757", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om overførsel af fjerkræ og fjervildt samt dele heraf mellem Fænø og den øvrige del af landet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970075705
