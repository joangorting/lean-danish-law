import DkLaw.Basic

namespace DkLaw.D.B20060064205
open DkLaw

def law : Law :=
  ⟨"B20060064205", "/eli/lta/2006/642", "BEKH",
   "Bekendtgørelse om kommunernes pligt til at koordinere handleplaner med kriminalforsorgen for visse persongrupper", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060064205
