import DkLaw.Basic

namespace DkLaw.D.B19940002105
open DkLaw

def law : Law :=
  ⟨"B19940002105", "/eli/lta/1994/21", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om sortering af fersk fisk ved salg på hjemmemarkedet", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19940002105
