import DkLaw.Basic

namespace DkLaw.D.B19871002805
open DkLaw

def law : Law :=
  ⟨"B19871002805", "/eli/retsinfo/1987/10028", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om takster for speciallægehjælp (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19871002805
