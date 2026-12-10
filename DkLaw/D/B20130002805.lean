import DkLaw.Basic

namespace DkLaw.D.B20130002805
open DkLaw

def law : Law :=
  ⟨"B20130002805", "/eli/lta/2013/28", "BEKH",
   "Bekendtgørelse om gennemførelse af Kommissionens afgørelse af 23. juli 2012 om ændring og ophævelse af forskellige tekniske specifikationer for interoperabilitet", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130002805
