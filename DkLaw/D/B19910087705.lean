import DkLaw.Basic

namespace DkLaw.D.B19910087705
open DkLaw

def law : Law :=
  ⟨"B19910087705", "/eli/lta/1991/877", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om mærkning af færdigpakket kød m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910087705
