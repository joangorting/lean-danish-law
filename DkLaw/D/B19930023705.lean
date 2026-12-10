import DkLaw.Basic

namespace DkLaw.D.B19930023705
open DkLaw

def law : Law :=
  ⟨"B19930023705", "/eli/lta/1993/237", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om luftfartøjers luftdygtighed m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930023705
