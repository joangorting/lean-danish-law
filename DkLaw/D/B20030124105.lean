import DkLaw.Basic

namespace DkLaw.D.B20030124105
open DkLaw

def law : Law :=
  ⟨"B20030124105", "/eli/lta/2003/1241", "BEKH",
   "Bekendtgørelse om midlertidig godtgørelse til visse momspligtige efter momsloven og indeholdelsespligtige, der anvender elektronisk angivelse og betaling af moms, indeholdt A-skat, arbejdsmarkedsbidra", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030124105
