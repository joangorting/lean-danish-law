import DkLaw.Basic

namespace DkLaw.D.B19630004705
open DkLaw

def law : Law :=
  ⟨"B19630004705", "/eli/lta/1963/47", "BEKH",
   "Bekendtgørelse om fredning af dele af Draved Skov.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19630004705
