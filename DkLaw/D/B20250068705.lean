import DkLaw.Basic

namespace DkLaw.D.B20250068705
open DkLaw

def law : Law :=
  ⟨"B20250068705", "/eli/lta/2025/687", "BEKH",
   "Bekendtgørelse for Grønland om landbaserede væddemål", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 5, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 9, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 3, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 1", "19", 3⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 14, stk. 1", "18", 0⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 17, stk. 3", "2", 0⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 18, stk. 7", "2", 4⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 2", "4", 1⟩, ⟨"§ 19, stk. 3", "5", 2⟩, ⟨"§ 19, stk. 6", "2", 4⟩, ⟨"§ 20", "17", 0⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 2", "15", 2⟩, ⟨"§ 21, stk. 2", "15", 3⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 36, stk. 1", "2", 1⟩, ⟨"§ 36, stk. 1", "3", 0⟩, ⟨"§ 36, stk. 1", "11", 0⟩, ⟨"§ 36, stk. 1", "12", 1⟩, ⟨"§ 36, stk. 1", "12", 3⟩, ⟨"§ 36, stk. 1", "13", 0⟩, ⟨"§ 36, stk. 1", "17", 0⟩, ⟨"§ 36, stk. 1", "19", 1⟩, ⟨"§ 36, stk. 1", "19", 2⟩, ⟨"§ 36, stk. 1", "19", 3⟩, ⟨"§ 36, stk. 1", "19", 4⟩, ⟨"§ 36, stk. 1", "19", 5⟩, ⟨"§ 36, stk. 1", "20", 0⟩, ⟨"§ 36, stk. 1", "23", 0⟩, ⟨"§ 36, stk. 1", "25", 0⟩, ⟨"§ 36, stk. 1", "26", 2⟩, ⟨"§ 36, stk. 1", "28", 0⟩, ⟨"§ 36, stk. 1", "29", 0⟩, ⟨"§ 36, stk. 1", "30", 1⟩, ⟨"§ 36, stk. 1", "31", 1⟩, ⟨"§ 36, stk. 1", "33", 0⟩, ⟨"§ 36, stk. 1", "34", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250068705
