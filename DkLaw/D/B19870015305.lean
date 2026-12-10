import DkLaw.Basic

namespace DkLaw.D.B19870015305
open DkLaw

def law : Law :=
  ⟨"B19870015305", "/eli/lta/1987/153", "BEKH",
   "Bekendtgørelse om autorisation af et ritual for præstevielse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19870015305
