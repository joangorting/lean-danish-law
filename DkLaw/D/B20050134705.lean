import DkLaw.Basic

namespace DkLaw.D.B20050134705
open DkLaw

def law : Law :=
  ⟨"B20050134705", "/eli/lta/2005/1347", "BEKH",
   "Bekendtgørelse om unges arbejde i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050134705
