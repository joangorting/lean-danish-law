import DkLaw.Basic

namespace DkLaw.D.A20250033329
open DkLaw

def law : Law :=
  ⟨"A20250033329", "/eli/lta/2025/333", "LBKH",
   "Bekendtgørelse af lov om MitID og NemLog-in", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "8", 2⟩, ⟨"§ 2", "8", 3⟩, ⟨"§ 3, stk. 2", "4", 2⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 8, stk. 3", "9", 4⟩, ⟨"§ 8, stk. 4", "2", 0⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 10", "8", 1⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 11, stk. 1", "8", 2⟩, ⟨"§ 11, stk. 2", "8", 2⟩, ⟨"§ 11, stk. 3", "8", 3⟩, ⟨"§ 11, stk. 4", "8", 2⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 12", "2", 0⟩, ⟨"§ 12", "8", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 16", "3", 0⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 17", "6", 1⟩, ⟨"§ 17", "11", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 1", "4", 2⟩, ⟨"§ 20, stk. 1", "5", 1⟩, ⟨"§ 20, stk. 2", "9", 4⟩, ⟨"§ 20, stk. 2", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250033329
