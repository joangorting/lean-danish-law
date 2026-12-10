import DkLaw.Basic

namespace DkLaw.D.A20020014030
open DkLaw

def law : Law :=
  ⟨"A20020014030", "/eli/lta/2002/140", "LOVH",
   "Lov om ophævelse af lov om servicejob", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20020014030
