import DkLaw.Basic

namespace DkLaw.D.B20080042405
open DkLaw

def law : Law :=
  ⟨"B20080042405", "/eli/lta/2008/424", "BEKH",
   "Bekendtgørelse om gennemførelse af Kommissionens beslutning af 23. april 2008 om ændring af bilag A i beslutning 2006/679/EF af 28. marts 2006 om den tekniske specifikation for interoperabilitet vedrø", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080042405
