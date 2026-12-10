import DkLaw.Basic

namespace DkLaw.D.B20250000405
open DkLaw

def law : Law :=
  ⟨"B20250000405", "/eli/lta/2025/4", "BEKH",
   "Bekendtgørelse om køre- og hviletidsbestemmelserne i vejtransport og kontrol med arbejdstid", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 3, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 12, stk. 1", "7", 4⟩, ⟨"§ 12, stk. 2", "13", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 16", "7", 4⟩, ⟨"§ 17", "24", 1⟩, ⟨"§ 17", "24", 2⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 25, stk. 3", "25", 1⟩, ⟨"§ 25, stk. 3", "25", 2⟩, ⟨"§ 32", "3", 0⟩, ⟨"§ 33, stk. 2", "4", 0⟩, ⟨"§ 33, stk. 2", "22", 0⟩, ⟨"§ 33, stk. 2", "31", 0⟩, ⟨"§ 33, stk. 3", "17", 0⟩, ⟨"§ 34", "4", 0⟩, ⟨"§ 34", "6", 0⟩, ⟨"§ 34", "31", 0⟩, ⟨"§ 34", "32", 0⟩, ⟨"§ 34", "33", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250000405
