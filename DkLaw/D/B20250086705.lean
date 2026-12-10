import DkLaw.Basic

namespace DkLaw.D.B20250086705
open DkLaw

def law : Law :=
  ⟨"B20250086705", "/eli/lta/2025/867", "BEKH",
   "Bekendtgørelse om vandindvinding og vandforsyning", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 2, []⟩ (.node .leaf "27" ⟨"active", 3, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf)) "33" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf))) "38" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf) "40" ⟨"active", 2, []⟩ (.node .leaf "41" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "17", 0⟩, ⟨"§ 5, stk. 1", "21", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 1", "20", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "7", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 24", "7", 0⟩, ⟨"§ 24", "12", 0⟩, ⟨"§ 24", "15", 2⟩, ⟨"§ 24", "15", 3⟩, ⟨"§ 25", "23", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 28", "8", 0⟩, ⟨"§ 28", "9", 0⟩, ⟨"§ 28", "11", 0⟩, ⟨"§ 28", "12", 0⟩, ⟨"§ 28", "15", 2⟩, ⟨"§ 28", "15", 3⟩, ⟨"§ 28", "10", 1⟩, ⟨"§ 28", "10", 2⟩, ⟨"§ 28", "10", 3⟩, ⟨"§ 30, stk. 2", "47", 1⟩, ⟨"§ 31", "8", 0⟩, ⟨"§ 31", "9", 0⟩, ⟨"§ 31", "11", 0⟩, ⟨"§ 31", "12", 0⟩, ⟨"§ 31", "15", 2⟩, ⟨"§ 31", "15", 3⟩, ⟨"§ 33, stk. 4", "33", 1⟩, ⟨"§ 33, stk. 4", "33", 2⟩, ⟨"§ 33, stk. 4", "33", 3⟩, ⟨"§ 35", "33", 1⟩, ⟨"§ 36", "10", 1⟩, ⟨"§ 36", "28", 0⟩, ⟨"§ 36", "33", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 30, stk. 2", "§ 47", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250086705
