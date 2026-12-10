import DkLaw.Basic

namespace DkLaw.D.B20250144305
open DkLaw

def law : Law :=
  ⟨"B20250144305", "/eli/lta/2025/1443", "BEKH",
   "Bekendtgørelse om god skik for boligkredit", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 6, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 6, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 5, []⟩ .leaf)) "29" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 3", "10", 0⟩, ⟨"§ 18, stk. 2", "21", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "18", 1⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 32, stk. 1", "31", 0⟩, ⟨"§ 32, stk. 1", "9", 2⟩, ⟨"§ 32, stk. 1", "10", 0⟩, ⟨"§ 32, stk. 1", "12", 0⟩, ⟨"§ 32, stk. 2", "14", 0⟩, ⟨"§ 33, stk. 2", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250144305
