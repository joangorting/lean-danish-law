import DkLaw.Basic

namespace DkLaw.D.B20250133005
open DkLaw

def law : Law :=
  ⟨"B20250133005", "/eli/lta/2025/1330", "BEKH",
   "Bekendtgørelse om international transport af letfordærvelige fødevarer", "ATP-bekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 4, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)))) "25" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 4, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 2⟩, ⟨"§ 1, stk. 1", "11", 3⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "17", 1⟩, ⟨"§ 1, stk. 4", "18", 1⟩, ⟨"§ 1, stk. 4", "18", 2⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11, stk. 4", "2", 2⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "2", 0⟩, ⟨"§ 13", "11", 2⟩, ⟨"§ 17, stk. 4", "18", 0⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 29", "1", 3⟩, ⟨"§ 29", "11", 2⟩, ⟨"§ 29", "11", 1⟩, ⟨"§ 30, stk. 1", "1", 3⟩, ⟨"§ 30, stk. 1", "11", 2⟩, ⟨"§ 30, stk. 1", "11", 1⟩, ⟨"§ 30, stk. 2", "11", 1⟩, ⟨"§ 30, stk. 2", "11", 2⟩, ⟨"§ 32", "29", 0⟩, ⟨"§ 32", "30", 1⟩, ⟨"§ 32", "11", 1⟩, ⟨"§ 32", "11", 2⟩, ⟨"§ 33, stk. 1", "1", 0⟩, ⟨"§ 33, stk. 1", "7", 1⟩, ⟨"§ 33, stk. 1", "11", 1⟩, ⟨"§ 33, stk. 1", "11", 2⟩, ⟨"§ 33, stk. 1", "11", 5⟩, ⟨"§ 33, stk. 1", "11", 6⟩, ⟨"§ 33, stk. 1", "17", 0⟩, ⟨"§ 33, stk. 1", "18", 0⟩, ⟨"§ 33, stk. 1", "22", 0⟩, ⟨"§ 33, stk. 1", "32", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250133005
