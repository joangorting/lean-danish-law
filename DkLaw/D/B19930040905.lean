import DkLaw.Basic

namespace DkLaw.D.B19930040905
open DkLaw

def law : Law :=
  ⟨"B19930040905", "/eli/lta/1993/409", "BEKH",
   "Bekendtgørelse for Grønland om mægling i sager om separation og skilsmisse", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930040905
