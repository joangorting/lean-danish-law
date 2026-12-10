import DkLaw.Basic

namespace DkLaw.D.A19900027130
open DkLaw

def law : Law :=
  ⟨"A19900027130", "/eli/lta/1990/271", "LOVH",
   "Lov om ophævelse af visse love inden for Industriministeriets område og om ændring af forskellige lovbestemmelser (Afbureaukratisering)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19900027130
