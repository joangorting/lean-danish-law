import DkLaw.Basic

namespace DkLaw.D.B20040127905
open DkLaw

def law : Law :=
  ⟨"B20040127905", "/eli/lta/2004/1279", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om produktkontrol med visse kødprodukter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040127905
