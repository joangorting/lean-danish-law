import DkLaw.Basic

namespace DkLaw.D.B18980015505
open DkLaw

def law : Law :=
  ⟨"B18980015505", "/eli/lta/1898/155", "BEKH",
   "Bekendtgørelse angaaende Præsters Selvkommunion.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B18980015505
