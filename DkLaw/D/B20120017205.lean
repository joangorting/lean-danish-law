import DkLaw.Basic

namespace DkLaw.D.B20120017205
open DkLaw

def law : Law :=
  ⟨"B20120017205", "/eli/lta/2012/172", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om a-kassernes afholdelse af sygefraværssamtaler", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120017205
