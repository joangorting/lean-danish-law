import DkLaw.Basic

namespace DkLaw.D.B20250081505
open DkLaw

def law : Law :=
  ⟨"B20250081505", "/eli/lta/2025/815", "BEKH",
   "Bekendtgørelse om autorisation af veterinærsygeplejersker m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 5", "7", 1⟩, ⟨"§ 3, stk. 5", "7", 2⟩, ⟨"§ 3, stk. 5", "7", 3⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 2", "3", 5⟩, ⟨"§ 4, stk. 2", "3", 4⟩, ⟨"§ 4, stk. 2", "3", 6⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 4", "7", 1⟩, ⟨"§ 5, stk. 4", "7", 2⟩, ⟨"§ 5, stk. 4", "7", 3⟩, ⟨"§ 5, stk. 5", "4", 1⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 11, stk. 1", "1", 2⟩, ⟨"§ 11, stk. 4", "7", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 13, stk. 1", "1", 2⟩, ⟨"§ 15, stk. 1", "1", 2⟩, ⟨"§ 15, stk. 2", "1", 2⟩, ⟨"§ 16, stk. 1", "5", 4⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "11", 4⟩, ⟨"§ 16, stk. 1", "13", 1⟩, ⟨"§ 16, stk. 1", "13", 4⟩, ⟨"§ 16, stk. 1", "17", 4⟩, ⟨"§ 16, stk. 2", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250081505
