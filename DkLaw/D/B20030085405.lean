import DkLaw.Basic

namespace DkLaw.D.B20030085405
open DkLaw

def law : Law :=
  ⟨"B20030085405", "/eli/lta/2003/854", "BEKH",
   "Bekendtgørelse om satser pr. 1. januar 2004 i henhold til anordning om ikrafttræden af lov om sikring mod følger af arbejdsskade i Grønland", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030085405
