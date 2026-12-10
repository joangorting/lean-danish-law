import DkLaw.Basic

namespace DkLaw.D.A19920100830
open DkLaw

def law : Law :=
  ⟨"A19920100830", "/eli/lta/1992/1008", "LOVH",
   "Våbenlov for Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19920100830
