import DkLaw.Basic

namespace DkLaw.D.B19180048705
open DkLaw

def law : Law :=
  ⟨"B19180048705", "/eli/lta/1918/487", "BEKH",
   "Bekendtgørelse angaaende Handel med og Benyttelse af Mineralvandssifoner, Patentflasker og Kasser til Transport af Øl og Mineralvande.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19180048705
