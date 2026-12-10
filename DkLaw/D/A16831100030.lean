import DkLaw.Basic

namespace DkLaw.D.A16831100030
open DkLaw

def law : Law :=
  ⟨"A16831100030", "/eli/retsinfo/1683/11000", "LOVH",
   "Kong Christian Den Femtis Danske Lov (* 1) (* 2)", "Danske Lov",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A16831100030
