import DkLaw.Basic

namespace DkLaw.D.B20020016805
open DkLaw

def law : Law :=
  ⟨"B20020016805", "/eli/lta/2002/168", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om servicejob", "",
   (.node .leaf "1" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020016805
