import DkLaw.Basic

namespace DkLaw.D.B19360024105
open DkLaw

def law : Law :=
  ⟨"B19360024105", "/eli/lta/1936/241", "BEKH",
   "Bekendtgørelse om Fredning af Holsteinborg Nor.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19360024105
