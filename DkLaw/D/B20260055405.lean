import DkLaw.Basic

namespace DkLaw.D.B20260055405
open DkLaw

def law : Law :=
  ⟨"B20260055405", "/eli/lta/2026/554", "BEKH",
   "Bekendtgørelse om VE-bonusordning til naboer til vindmøller, solcelleanlæg, bølgekraftanlæg og vandkraftværker", "VE-bonusbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "8", 0⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 8, stk. 1", "16", 1⟩, ⟨"§ 8, stk. 1", "16", 2⟩, ⟨"§ 8, stk. 2", "16", 1⟩, ⟨"§ 8, stk. 2", "16", 2⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "15", 0⟩, ⟨"§ 13, stk. 2", "15", 3⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 2", "15", 3⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 2", "15", 2⟩, ⟨"§ 16, stk. 2", "15", 3⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "4", 0⟩, ⟨"§ 17, stk. 2", "14", 0⟩, ⟨"§ 18, stk. 1", "12", 4⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 22, stk. 1", "14", 0⟩, ⟨"§ 22, stk. 1", "4", 0⟩, ⟨"§ 22, stk. 1", "10", 0⟩, ⟨"§ 23, stk. 4", "12", 2⟩, ⟨"§ 23, stk. 5", "18", 0⟩, ⟨"§ 23, stk. 5", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260055405
