import DkLaw.Basic

namespace DkLaw.D.B19520037105
open DkLaw

def law : Law :=
  ⟨"B19520037105", "/eli/lta/1952/371", "BEKH",
   "Bekendtgørelse om anerkendelse af de til Det danske Baptistsamfund her i landet hørende trossamfund", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19520037105
