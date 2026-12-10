import DkLaw.Basic

namespace DkLaw.D.B20250039105
open DkLaw

def law : Law :=
  ⟨"B20250039105", "/eli/lta/2025/391", "BEKH",
   "Bekendtgørelse om den statslige låne- og garantiordning i Danmarks Eksport- og Investeringsfond til brug for genopbygning af kritisk infrastruktur i Ukraine", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 9, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 4, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 2", "2", 9⟩, ⟨"§ 2, stk. 3", "2", 9⟩, ⟨"§ 2, stk. 8", "1", 3⟩, ⟨"§ 5, stk. 1", "2", 7⟩, ⟨"§ 5, stk. 1", "2", 8⟩, ⟨"§ 5, stk. 2", "2", 6⟩, ⟨"§ 6, stk. 1", "2", 7⟩, ⟨"§ 6, stk. 1", "2", 8⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250039105
