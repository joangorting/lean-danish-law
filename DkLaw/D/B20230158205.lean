import DkLaw.Basic

namespace DkLaw.D.B20230158205
open DkLaw

def law : Law :=
  ⟨"B20230158205", "/eli/lta/2023/1582", "BEKH",
   "Bekendtgørelse for Færøerne om god skik for finansielle virksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 6, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "5", 4⟩, ⟨"§ 1, stk. 3", "6", 0⟩, ⟨"§ 1, stk. 3", "24", 0⟩, ⟨"§ 1, stk. 4", "4", 0⟩, ⟨"§ 1, stk. 4", "5", 1⟩, ⟨"§ 1, stk. 4", "5", 2⟩, ⟨"§ 1, stk. 4", "5", 3⟩, ⟨"§ 1, stk. 4", "8", 0⟩, ⟨"§ 1, stk. 4", "10", 0⟩, ⟨"§ 1, stk. 5", "7", 3⟩, ⟨"§ 1, stk. 5", "7", 4⟩, ⟨"§ 1, stk. 5", "11", 2⟩, ⟨"§ 1, stk. 6", "2", 1⟩, ⟨"§ 1, stk. 7", "15", 0⟩, ⟨"§ 1, stk. 7", "16", 0⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 2", "15", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 15, stk. 1", "11", 3⟩, ⟨"§ 15, stk. 2", "8", 3⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16, stk. 1", "15", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 23, stk. 2", "21", 1⟩, ⟨"§ 28, stk. 1", "5", 0⟩, ⟨"§ 30, stk. 1", "29", 1⟩, ⟨"§ 30, stk. 1", "5", 0⟩, ⟨"§ 30, stk. 1", "6", 1⟩, ⟨"§ 30, stk. 1", "6", 2⟩, ⟨"§ 30, stk. 1", "25", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230158205
