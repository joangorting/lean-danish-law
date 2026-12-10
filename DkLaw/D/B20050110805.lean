import DkLaw.Basic

namespace DkLaw.D.B20050110805
open DkLaw

def law : Law :=
  ⟨"B20050110805", "/eli/lta/2005/1108", "BEKH",
   "Bekendtgørelse om ophævelse af lov om afholdelse af frivillig offentlig auktion over avlsdyr", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050110805
