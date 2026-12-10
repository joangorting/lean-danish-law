import DkLaw.Basic

namespace DkLaw.D.B20260070705
open DkLaw

def law : Law :=
  ⟨"B20260070705", "/eli/lta/2026/707", "BEKH",
   "Bekendtgørelse om tilskud til ulvesikring af hegn og kompensation for ulveangreb på husdyr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "5", 0⟩, ⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 1, stk. 3", "13", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 5", "3", 2⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "1", 3⟩, ⟨"§ 9, stk. 1", "1", 4⟩, ⟨"§ 9, stk. 1", "1", 5⟩, ⟨"§ 9, stk. 1", "1", 6⟩, ⟨"§ 9, stk. 2", "3", 1⟩, ⟨"§ 9, stk. 2", "3", 2⟩, ⟨"§ 10, stk. 1", "3", 1⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 1⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 2", "13", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16", "13", 0⟩, ⟨"§ 17, stk. 2", "3", 1⟩, ⟨"§ 17, stk. 2", "5", 0⟩, ⟨"§ 17, stk. 2", "7", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 19", "13", 0⟩, ⟨"§ 19", "7", 0⟩, ⟨"§ 19", "5", 0⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21", "19", 0⟩, ⟨"§ 21", "5", 0⟩, ⟨"§ 22, stk. 1", "3", 1⟩, ⟨"§ 22, stk. 2", "3", 1⟩, ⟨"§ 23, stk. 1", "9", 0⟩, ⟨"§ 23, stk. 1", "12", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 1", "16", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260070705
