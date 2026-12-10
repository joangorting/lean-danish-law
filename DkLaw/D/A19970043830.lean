import DkLaw.Basic

namespace DkLaw.D.A19970043830
open DkLaw

def law : Law :=
  ⟨"A19970043830", "/eli/lta/1997/438", "LOVH",
   "Lov om indgåelse af protokol om ændring af dobbeltbeskatningsoverenskomsten mellem Danmark og Det Forenede Kongerige Storbritannien og Nordirland", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19970043830
