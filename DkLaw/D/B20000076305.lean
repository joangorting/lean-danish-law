import DkLaw.Basic

namespace DkLaw.D.B20000076305
open DkLaw

def law : Law :=
  ⟨"B20000076305", "/eli/lta/2000/763", "BEKH",
   "Bekendtgørelse om forretningsorden for Dommerudnævnelsesrådet for Færøerne", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000076305
