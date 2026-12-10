import DkLaw.Basic

namespace DkLaw.D.B19930074905
open DkLaw

def law : Law :=
  ⟨"B19930074905", "/eli/lta/1993/749", "BEKH",
   "Bekendtgørelse for Færørerne om behandling af lig", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930074905
