import DkLaw.Basic

namespace DkLaw.D.A20080036030
open DkLaw

def law : Law :=
  ⟨"A20080036030", "/eli/lta/2008/360", "LOVH",
   "Lov om meddelelse af dansk indfødsret til Marie Agathe Odile Cavallier", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20080036030
