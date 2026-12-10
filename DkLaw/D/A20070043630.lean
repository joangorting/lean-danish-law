import DkLaw.Basic

namespace DkLaw.D.A20070043630
open DkLaw

def law : Law :=
  ⟨"A20070043630", "/eli/lta/2007/436", "LOVH",
   "Lov om pengesedler i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20070043630
