import DkLaw.Basic

namespace DkLaw.D.B19880039805
open DkLaw

def law : Law :=
  ⟨"B19880039805", "/eli/lta/1988/398", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kvalitetskontrol med indførsel af får, bekendtgørelse om kvalitetskontrol med udførsel af får og bekendtgørelse om kvalitetskontrol med indførsel af he", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880039805
