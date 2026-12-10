import DkLaw.Basic

namespace DkLaw.D.B20100060405
open DkLaw

def law : Law :=
  ⟨"B20100060405", "/eli/lta/2010/604", "BEKH",
   "Bekendtgørelse om godkendelse af vedtægt om advokaters pligter med hensyn til behandlingen af betroede midler", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20100060405
