import DkLaw.Basic

namespace DkLaw.D.B19920015405
open DkLaw

def law : Law :=
  ⟨"B19920015405", "/eli/lta/1992/154", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om offentliggørelse af analyseresultater fra Statens Foderstofkontrol og om udlevering af kopiprøver fra kontrollen", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920015405
