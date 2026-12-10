import DkLaw.Basic

namespace DkLaw.D.B20000015305
open DkLaw

def law : Law :=
  ⟨"B20000015305", "/eli/lta/2000/153", "BEKH",
   "Bekendtgørelse om optagelse på de gymnasiale uddannelser og til studieforberedende enkeltfagsundervisning i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000015305
