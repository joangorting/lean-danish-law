import DkLaw.Basic

namespace DkLaw.D.B20250138805
open DkLaw

def law : Law :=
  ⟨"B20250138805", "/eli/lta/2025/1388", "BEKH",
   "Bekendtgørelse om transport af radioaktivt materiale", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 5, []⟩ .leaf)))) "27" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 4, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 4, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 2, []⟩ .leaf))) "36" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 4, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "7", 1⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 13, stk. 1", "7", 1⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "7", 1⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 17, stk. 1", "17", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 20, stk. 1", "7", 1⟩, ⟨"§ 20, stk. 1", "8", 0⟩, ⟨"§ 20, stk. 2", "7", 1⟩, ⟨"§ 20, stk. 2", "8", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 1", "7", 1⟩, ⟨"§ 24, stk. 1", "8", 0⟩, ⟨"§ 26, stk. 5", "26", 1⟩, ⟨"§ 27, stk. 1", "24", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 1⟩, ⟨"§ 30, stk. 4", "30", 3⟩, ⟨"§ 31", "29", 0⟩, ⟨"§ 33, stk. 4", "33", 3⟩, ⟨"§ 35, stk. 1", "7", 0⟩, ⟨"§ 35, stk. 1", "8", 0⟩, ⟨"§ 35, stk. 1", "9", 1⟩, ⟨"§ 35, stk. 1", "10", 0⟩, ⟨"§ 35, stk. 1", "14", 0⟩, ⟨"§ 35, stk. 1", "15", 1⟩, ⟨"§ 35, stk. 1", "15", 2⟩, ⟨"§ 35, stk. 1", "15", 4⟩, ⟨"§ 35, stk. 1", "16", 0⟩, ⟨"§ 35, stk. 1", "18", 0⟩, ⟨"§ 35, stk. 1", "19", 1⟩, ⟨"§ 35, stk. 1", "20", 0⟩, ⟨"§ 35, stk. 1", "21", 0⟩, ⟨"§ 35, stk. 1", "22", 1⟩, ⟨"§ 35, stk. 1", "22", 2⟩, ⟨"§ 35, stk. 1", "23", 1⟩, ⟨"§ 35, stk. 1", "23", 2⟩, ⟨"§ 35, stk. 1", "24", 0⟩, ⟨"§ 35, stk. 1", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250138805
