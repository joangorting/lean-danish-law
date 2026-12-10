import DkLaw.Basic

namespace DkLaw.D.B20050134505
open DkLaw

def law : Law :=
  ⟨"B20050134505", "/eli/lta/2005/1345", "BEKH",
   "Bekendtgørelse om forretningsorden for Det Grønlandske Arbejdsmiljøråd", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050134505
