import DkLaw.Basic

namespace DkLaw.D.A19970110230
open DkLaw

def law : Law :=
  ⟨"A19970110230", "/eli/lta/1997/1102", "LOVH",
   "Lov om indgåelse af protokol om ændring af overenskomst mellem de nordiske lande til undgåelse af dobbeltbeskatning for så vidt angår indkomst- og formueskatter", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19970110230
