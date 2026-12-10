import DkLaw.Basic

namespace DkLaw.D.A19980090630
open DkLaw

def law : Law :=
  ⟨"A19980090630", "/eli/lta/1998/906", "LOVH",
   "Lov for Grønland om hunde og dyreværn", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19980090630
