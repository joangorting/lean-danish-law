import DkLaw.Basic

namespace DkLaw.D.B20050014405
open DkLaw

def law : Law :=
  ⟨"B20050014405", "/eli/lta/2005/144", "BEKH",
   "Bekendtgørelse om udbetaling af særligt tilskud til kommuner som følge af nedsættelse af den amtskommunale grundskyldpromille", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050014405
