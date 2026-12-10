import DkLaw.Basic

namespace DkLaw.D.A20080119330
open DkLaw

def law : Law :=
  ⟨"A20080119330", "/eli/lta/2008/1193", "LOVH",
   "Lov om indgåelse af protokol om ændring af overenskomst mellem de nordiske lande til undgåelse af dobbeltbeskatning, for så vidt angår indkomst- og formueskatter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20080119330
