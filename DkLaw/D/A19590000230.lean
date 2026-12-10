import DkLaw.Basic

namespace DkLaw.D.A19590000230
open DkLaw

def law : Law :=
  ⟨"A19590000230", "/eli/ltb/1959/2", "LOVH",
   "Normeringslov for finansåret 1959-60", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19590000230
