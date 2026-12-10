import DkLaw.Basic

namespace DkLaw.D.B19990005205
open DkLaw

def law : Law :=
  ⟨"B19990005205", "/eli/lta/1999/52", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om bistand til forsendelse af søfarendes hyremidler", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990005205
