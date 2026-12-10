import DkLaw.Basic

namespace DkLaw.D.A19940094530
open DkLaw

def law : Law :=
  ⟨"A19940094530", "/eli/lta/1994/945", "LOVH",
   "Lov om ophævelse af lov om indgåelse af overenskomster med fremmede stater til undgåelse af dobbeltbeskatning m.v.", "Dobbeltbeskatningsloven",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19940094530
