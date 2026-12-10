import DkLaw.Basic

namespace DkLaw.D.B20080112305
open DkLaw

def law : Law :=
  ⟨"B20080112305", "/eli/lta/2008/1123", "BEKH",
   "Bekendtgørelse om ikrafttræden af overenskomst af 26. januar 2006 om ændring af konventionen mellem Danmark, Finland, Island, Norge og Sverige indeholdende internationalprivatretlige bestemmelser om æ", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20080112305
