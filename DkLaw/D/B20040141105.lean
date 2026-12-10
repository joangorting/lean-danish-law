import DkLaw.Basic

namespace DkLaw.D.B20040141105
open DkLaw

def law : Law :=
  ⟨"B20040141105", "/eli/lta/2004/1411", "BEKH",
   "Bekendtgørelse om midlertidig godtgørelse til visse momspligtige efter momsloven og indeholdelsespligtige, der anvender elektronisk angivelse og betaling af moms, indeholdt A-skat og arbejdsmarkedsbid", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040141105
