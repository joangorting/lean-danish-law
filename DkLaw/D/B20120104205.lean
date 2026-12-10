import DkLaw.Basic

namespace DkLaw.D.B20120104205
open DkLaw

def law : Law :=
  ⟨"B20120104205", "/eli/lta/2012/1042", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om dokumentation ved udbetalinger til arbejdsløshedskassemedlemmer, der overgår fra sygedagpenge til arbejdsløshedsdagpenge", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120104205
