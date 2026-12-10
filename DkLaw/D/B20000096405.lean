import DkLaw.Basic

namespace DkLaw.D.B20000096405
open DkLaw

def law : Law :=
  ⟨"B20000096405", "/eli/lta/2000/964", "BEKH",
   "Bekendtgørelse om ophævelse af lov om tilskud til efteruddannelse inden for jordbrugserhvervene, lov om tilskud til strukturprojekter inden for jordbruget, og dele af lov om støtte til jordbrugets str", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000096405
