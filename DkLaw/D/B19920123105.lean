import DkLaw.Basic

namespace DkLaw.D.B19920123105
open DkLaw

def law : Law :=
  ⟨"B19920123105", "/eli/lta/1992/1231", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om Dansk Data Arkiv ved Odense Universitet.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920123105
