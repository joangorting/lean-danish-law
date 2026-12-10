import DkLaw.Basic

namespace DkLaw.D.B19870026005
open DkLaw

def law : Law :=
  ⟨"B19870026005", "/eli/lta/1987/260", "BEKH",
   "Bekendtgørelse om godkendelse af et nyt toldflag", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870026005
