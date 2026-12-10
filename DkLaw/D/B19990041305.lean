import DkLaw.Basic

namespace DkLaw.D.B19990041305
open DkLaw

def law : Law :=
  ⟨"B19990041305", "/eli/lta/1999/413", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om sejlads gennem arbejdsområderne i Dorgden", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990041305
