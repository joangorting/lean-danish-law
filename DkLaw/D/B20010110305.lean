import DkLaw.Basic

namespace DkLaw.D.B20010110305
open DkLaw

def law : Law :=
  ⟨"B20010110305", "/eli/lta/2001/1103", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om apotekernes videregivelse af oplysninger om omsætning af lægemidler", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010110305
