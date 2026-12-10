import DkLaw.Basic

namespace DkLaw.D.B19910075505
open DkLaw

def law : Law :=
  ⟨"B19910075505", "/eli/lta/1991/755", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod indførsel af grøntsager og frugter fra Peru", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19910075505
