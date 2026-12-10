import DkLaw.Basic

namespace DkLaw.D.B20050022305
open DkLaw

def law : Law :=
  ⟨"B20050022305", "/eli/lta/2005/223", "BEKH",
   "Bekendtgørelse om ophævelse af lov om Danmarks Pædagogiske Universitet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050022305
