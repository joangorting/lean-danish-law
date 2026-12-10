import DkLaw.Basic

namespace DkLaw.D.B19930103405
open DkLaw

def law : Law :=
  ⟨"B19930103405", "/eli/lta/1993/1034", "BEKH",
   "Bekendtgørelse om ophævelse af visse bestemmelser i lov om mælk og konsummælkprodukter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930103405
