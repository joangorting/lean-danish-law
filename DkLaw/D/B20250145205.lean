import DkLaw.Basic

namespace DkLaw.D.B20250145205
open DkLaw

def law : Law :=
  ⟨"B20250145205", "/eli/lta/2025/1452", "BEKH",
   "Bekendtgørelse om assisteret reproduktion", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 3", "3", 1⟩, ⟨"§ 6", "3", 1⟩, ⟨"§ 12, stk. 1", "20", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 17, stk. 1", "20", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 25, stk. 1", "2", 1⟩, ⟨"§ 25, stk. 1", "3", 0⟩, ⟨"§ 25, stk. 1", "6", 0⟩, ⟨"§ 25, stk. 1", "7", 1⟩, ⟨"§ 25, stk. 1", "8", 0⟩, ⟨"§ 25, stk. 1", "9", 0⟩, ⟨"§ 25, stk. 1", "11", 0⟩, ⟨"§ 25, stk. 1", "12", 1⟩, ⟨"§ 25, stk. 1", "13", 0⟩, ⟨"§ 25, stk. 1", "14", 0⟩, ⟨"§ 25, stk. 1", "16", 0⟩, ⟨"§ 25, stk. 1", "17", 1⟩, ⟨"§ 25, stk. 1", "18", 0⟩, ⟨"§ 25, stk. 1", "20", 0⟩, ⟨"§ 25, stk. 1", "21", 1⟩, ⟨"§ 25, stk. 1", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250145205
