import DkLaw.Basic

namespace DkLaw.D.B20010063805
open DkLaw

def law : Law :=
  ⟨"B20010063805", "/eli/lta/2001/638", "BEKH",
   "Bekendtgørelse om sikring af indflyvningen til militære flyvepladser", "Sikring af indflyvning",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010063805
