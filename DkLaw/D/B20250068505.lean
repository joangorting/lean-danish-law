import DkLaw.Basic

namespace DkLaw.D.B20250068505
open DkLaw

def law : Law :=
  ⟨"B20250068505", "/eli/lta/2025/685", "BEKH",
   "Bekendtgørelse for Grønland om online væddemål", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 5, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 9, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 3, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 2, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 5", "18", 0⟩, ⟨"§ 7, stk. 1", "2", 4⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "2", 0⟩, ⟨"§ 7, stk. 5", "2", 0⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 13, stk. 1", "18", 0⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 17, stk. 3", "2", 0⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 18, stk. 7", "2", 4⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 6", "2", 4⟩, ⟨"§ 20", "17", 0⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 2", "14", 3⟩, ⟨"§ 21, stk. 2", "14", 4⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 24, stk. 2", "6", 2⟩, ⟨"§ 35, stk. 1", "2", 1⟩, ⟨"§ 35, stk. 1", "3", 0⟩, ⟨"§ 35, stk. 1", "6", 0⟩, ⟨"§ 35, stk. 1", "7", 1⟩, ⟨"§ 35, stk. 1", "7", 2⟩, ⟨"§ 35, stk. 1", "7", 3⟩, ⟨"§ 35, stk. 1", "7", 4⟩, ⟨"§ 35, stk. 1", "7", 6⟩, ⟨"§ 35, stk. 1", "8", 0⟩, ⟨"§ 35, stk. 1", "17", 0⟩, ⟨"§ 35, stk. 1", "19", 1⟩, ⟨"§ 35, stk. 1", "19", 2⟩, ⟨"§ 35, stk. 1", "19", 3⟩, ⟨"§ 35, stk. 1", "19", 4⟩, ⟨"§ 35, stk. 1", "19", 5⟩, ⟨"§ 35, stk. 1", "20", 0⟩, ⟨"§ 35, stk. 1", "23", 0⟩, ⟨"§ 35, stk. 1", "24", 1⟩, ⟨"§ 35, stk. 1", "24", 3⟩, ⟨"§ 35, stk. 1", "25", 2⟩, ⟨"§ 35, stk. 1", "27", 0⟩, ⟨"§ 35, stk. 1", "28", 0⟩, ⟨"§ 35, stk. 1", "29", 1⟩, ⟨"§ 35, stk. 1", "30", 1⟩, ⟨"§ 35, stk. 1", "32", 0⟩, ⟨"§ 35, stk. 1", "33", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250068505
