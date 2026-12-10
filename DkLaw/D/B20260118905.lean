import DkLaw.Basic

namespace DkLaw.D.B20260118905
open DkLaw

def law : Law :=
  ⟨"B20260118905", "/eli/lta/2026/1189", "BEKH",
   "Bekendtgørelse om tilsætning af visse andre stoffer end vitaminer og mineraler til fødevarer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 6, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 4", "5", 0⟩, ⟨"§ 3, stk. 4", "8", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "6", 2⟩, ⟨"§ 9, stk. 1", "6", 3⟩, ⟨"§ 9, stk. 1", "8", 3⟩, ⟨"§ 9, stk. 1", "8", 4⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11", "6", 2⟩, ⟨"§ 11", "6", 3⟩, ⟨"§ 11", "6", 4⟩, ⟨"§ 11", "6", 5⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 11", "8", 1⟩, ⟨"§ 11", "8", 6⟩, ⟨"§ 12, stk. 1", "3", 1⟩, ⟨"§ 12, stk. 1", "3", 3⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "6", 6⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 1", "8", 1⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 1", "6", 5⟩, ⟨"§ 12, stk. 1", "8", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260118905
