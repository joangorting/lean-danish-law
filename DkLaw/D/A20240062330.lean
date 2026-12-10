import DkLaw.Basic

namespace DkLaw.D.A20240062330
open DkLaw

def law : Law :=
  ⟨"A20240062330", "/eli/lta/2024/623", "LOVH",
   "Lov om årpenge for dronning Margrethe", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20240062330
