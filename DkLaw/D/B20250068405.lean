import DkLaw.Basic

namespace DkLaw.D.B20250068405
open DkLaw

def law : Law :=
  ⟨"B20250068405", "/eli/lta/2025/684", "BEKH",
   "Bekendtgørelse om online væddemål", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 5, []⟩ .leaf))) "17" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 7, []⟩ .leaf) "19" ⟨"active", 6, []⟩ (.node .leaf "2" ⟨"active", 6, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 9, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 3, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 3, []⟩ .leaf))) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 5", "18", 0⟩, ⟨"§ 7, stk. 1", "2", 4⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "2", 0⟩, ⟨"§ 7, stk. 5", "2", 0⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 13, stk. 1", "18", 0⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 17, stk. 3", "2", 0⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 18, stk. 7", "2", 4⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 6", "2", 4⟩, ⟨"§ 20", "17", 0⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 21, stk. 2", "14", 3⟩, ⟨"§ 21, stk. 2", "14", 4⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 24, stk. 2", "6", 2⟩, ⟨"§ 32, stk. 1", "2", 1⟩, ⟨"§ 32, stk. 1", "3", 0⟩, ⟨"§ 32, stk. 1", "6", 0⟩, ⟨"§ 32, stk. 1", "7", 1⟩, ⟨"§ 32, stk. 1", "7", 2⟩, ⟨"§ 32, stk. 1", "7", 3⟩, ⟨"§ 32, stk. 1", "7", 4⟩, ⟨"§ 32, stk. 1", "7", 6⟩, ⟨"§ 32, stk. 1", "8", 0⟩, ⟨"§ 32, stk. 1", "17", 0⟩, ⟨"§ 32, stk. 1", "19", 1⟩, ⟨"§ 32, stk. 1", "19", 2⟩, ⟨"§ 32, stk. 1", "19", 3⟩, ⟨"§ 32, stk. 1", "19", 4⟩, ⟨"§ 32, stk. 1", "19", 5⟩, ⟨"§ 32, stk. 1", "20", 0⟩, ⟨"§ 32, stk. 1", "23", 0⟩, ⟨"§ 32, stk. 1", "24", 1⟩, ⟨"§ 32, stk. 1", "24", 3⟩, ⟨"§ 32, stk. 1", "25", 2⟩, ⟨"§ 32, stk. 1", "26", 0⟩, ⟨"§ 32, stk. 1", "27", 1⟩, ⟨"§ 32, stk. 1", "28", 1⟩, ⟨"§ 32, stk. 1", "28", 2⟩, ⟨"§ 32, stk. 1", "30", 0⟩, ⟨"§ 32, stk. 1", "31", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250068405
