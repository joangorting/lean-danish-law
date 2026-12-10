import DkLaw.Basic

namespace DkLaw.D.B19530014205
open DkLaw

def law : Law :=
  ⟨"B19530014205", "/eli/lta/1953/142", "BEKH",
   "Bekendtgørelse om fredning af Allindelille fredskov.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19530014205
