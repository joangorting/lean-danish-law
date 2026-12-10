import DkLaw.Basic

namespace DkLaw.D.B19910050705
open DkLaw

def law : Law :=
  ⟨"B19910050705", "/eli/lta/1991/507", "BEKH",
   "Bekendtgørelse om ophævelse af anordning om eksamenssproget ved de højere uddannelsesinstitutioner", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910050705
