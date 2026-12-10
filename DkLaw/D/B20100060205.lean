import DkLaw.Basic

namespace DkLaw.D.B20100060205
open DkLaw

def law : Law :=
  ⟨"B20100060205", "/eli/lta/2010/602", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om faktureringsregler for formidling af annoncer og reklamer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100060205
