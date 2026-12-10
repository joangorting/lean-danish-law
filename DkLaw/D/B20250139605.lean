import DkLaw.Basic

namespace DkLaw.D.B20250139605
open DkLaw

def law : Law :=
  ⟨"B20250139605", "/eli/lta/2025/1396", "BEKH",
   "Bekendtgørelse om opholdsrum og fritidsfaciliteter i handelsskibe", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 8, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 5, []⟩ .leaf) "25" ⟨"active", 4, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)))) "27" ⟨"active", 4, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 3, []⟩ .leaf)) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 2, []⟩ (.node .leaf "35" ⟨"active", 2, []⟩ .leaf))) "36" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 5, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 2", "13", 0⟩, ⟨"§ 2, stk. 2", "18", 0⟩, ⟨"§ 2, stk. 2", "19", 0⟩, ⟨"§ 2, stk. 2", "28", 0⟩, ⟨"§ 2, stk. 2", "30", 0⟩, ⟨"§ 4, stk. 3", "12", 2⟩, ⟨"§ 4, stk. 3", "18", 1⟩, ⟨"§ 4, stk. 3", "26", 2⟩, ⟨"§ 4, stk. 3", "30", 1⟩, ⟨"§ 4, stk. 3", "30", 2⟩, ⟨"§ 4, stk. 4", "8", 0⟩, ⟨"§ 4, stk. 4", "15", 4⟩, ⟨"§ 4, stk. 4", "19", 3⟩, ⟨"§ 4, stk. 4", "25", 4⟩, ⟨"§ 4, stk. 4", "30", 3⟩, ⟨"§ 4, stk. 4", "32", 3⟩, ⟨"§ 6", "11", 0⟩, ⟨"§ 6", "12", 0⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 8, stk. 1", "11", 0⟩, ⟨"§ 9", "11", 0⟩, ⟨"§ 12, stk. 5", "11", 0⟩, ⟨"§ 12, stk. 6", "11", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 29, stk. 4", "29", 1⟩, ⟨"§ 31, stk. 2", "34", 2⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 34, stk. 2", "34", 1⟩, ⟨"§ 36, stk. 1", "5", 0⟩, ⟨"§ 37, stk. 2", "36", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250139605
