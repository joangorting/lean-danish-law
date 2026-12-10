import DkLaw.Basic

namespace DkLaw.D.B18980012005
open DkLaw

def law : Law :=
  ⟨"B18980012005", "/eli/lta/1898/120", "BEKH",
   "Bekendtgørelse angaaende Autorisation af et nyt Ritual for Præstevielse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18980012005
