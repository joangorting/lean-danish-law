import DkLaw.Basic

namespace DkLaw.D.B19880039605
open DkLaw

def law : Law :=
  ⟨"B19880039605", "/eli/lta/1988/396", "BEKH",
   "Bekendtgørelse om ophævelse af instruks for veterinærpolitiet ved offentlig behandling af mund- og klovesyge", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880039605
