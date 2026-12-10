import DkLaw.Basic

namespace DkLaw.D.B19950058905
open DkLaw

def law : Law :=
  ⟨"B19950058905", "/eli/lta/1995/589", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om indførsel af fisk og fiskevarer fra Peru (* 1)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950058905
