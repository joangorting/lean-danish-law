import DkLaw.Basic

namespace DkLaw.D.B18980011905
open DkLaw

def law : Law :=
  ⟨"B18980011905", "/eli/lta/1898/119", "BEKH",
   "Bekendtgørelse angaaende Autorisation af et nyt Ritual for Bispevielse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18980011905
