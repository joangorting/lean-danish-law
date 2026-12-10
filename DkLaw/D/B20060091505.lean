import DkLaw.Basic

namespace DkLaw.D.B20060091505
open DkLaw

def law : Law :=
  ⟨"B20060091505", "/eli/lta/2006/915", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse for Grønland om egenkontrol i fødevarevirksomheder m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060091505
