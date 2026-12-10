import DkLaw.Basic

namespace DkLaw.D.A20240015129
open DkLaw

def law : Law :=
  ⟨"A20240015129", "/eli/lta/2024/151", "LBKH",
   "Bekendtgørelse af postlov", "Postloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"repealed", 0, []⟩ .leaf))) "18" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"repealed", 0, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 6, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 5, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 4, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 2", "6", 3⟩, ⟨"§ 6, stk. 3", "3", 1⟩, ⟨"§ 10", "6", 4⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "9", 0⟩, ⟨"§ 13, stk. 5", "13", 2⟩, ⟨"§ 13, stk. 5", "13", 3⟩, ⟨"§ 13, stk. 6", "13", 2⟩, ⟨"§ 13, stk. 6", "13", 3⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 2⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 15", "14", 3⟩, ⟨"§ 20, stk. 2", "14", 3⟩, ⟨"§ 20, stk. 2", "14", 4⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 28, stk. 1", "6", 1⟩, ⟨"§ 28, stk. 1", "8", 1⟩, ⟨"§ 28, stk. 1", "8", 2⟩, ⟨"§ 28, stk. 1", "8", 3⟩, ⟨"§ 28, stk. 1", "9", 1⟩, ⟨"§ 28, stk. 1", "11", 0⟩, ⟨"§ 28, stk. 1", "12", 0⟩, ⟨"§ 28, stk. 1", "13", 4⟩, ⟨"§ 28, stk. 1", "16", 0⟩, ⟨"§ 28, stk. 1", "24", 0⟩, ⟨"§ 28, stk. 2", "3", 1⟩, ⟨"§ 28, stk. 3", "7", 1⟩, ⟨"§ 28, stk. 3", "7", 2⟩, ⟨"§ 28, stk. 3", "3", 1⟩, ⟨"§ 32, stk. 2", "8", 1⟩, ⟨"§ 32, stk. 3", "8", 1⟩, ⟨"§ 32, stk. 4", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240015129
