import DkLaw.Basic

namespace DkLaw.D.A20020104430
open DkLaw

def law : Law :=
  ⟨"A20020104430", "/eli/lta/2002/1044", "LOVH",
   "Lov om ophævelse af lov om midlertidig opholdstilladelse til visse personer fra det tidligere Jugoslavien m.v. samt om ændring af udlændingeloven og forskellige skattelove (Ophævelse af jugoslaverlove", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20020104430
