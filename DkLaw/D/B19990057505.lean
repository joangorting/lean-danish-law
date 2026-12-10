import DkLaw.Basic

namespace DkLaw.D.B19990057505
open DkLaw

def law : Law :=
  ⟨"B19990057505", "/eli/lta/1999/575", "BEKH",
   "Bekendtgørelse om godkendelse af et nyt flag for DSB", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19990057505
