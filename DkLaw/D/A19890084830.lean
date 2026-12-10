import DkLaw.Basic

namespace DkLaw.D.A19890084830
open DkLaw

def law : Law :=
  ⟨"A19890084830", "/eli/lta/1989/848", "LOVH",
   "Lov om ophævelse af visse love under Landbrugsministeriet og om ændring af lov om bekæmpelse af muldvarpe samt om ændring af lov om frikommuner (Afbureaukratisering m.v.)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19890084830
