import DkLaw.Basic

namespace DkLaw.D.B20070136905
open DkLaw

def law : Law :=
  ⟨"B20070136905", "/eli/lta/2007/1369", "BEKH",
   "Bekendtgørelse af ophævelse om hjemmeværnets distriktsudvalg", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070136905
