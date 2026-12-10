import DkLaw.Basic

namespace DkLaw.D.B20020010405
open DkLaw

def law : Law :=
  ⟨"B20020010405", "/eli/lta/2002/104", "BEKH",
   "Bekendtgørelse om forretningsorden for Dommerudnævnelsesrådet for Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020010405
