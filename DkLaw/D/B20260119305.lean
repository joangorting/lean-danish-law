import DkLaw.Basic

namespace DkLaw.D.B20260119305
open DkLaw

def law : Law :=
  ⟨"B20260119305", "/eli/lta/2026/1193", "BEKH",
   "Bekendtgørelse om tilskud til ophugning af visse fiskefartøjer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "9", 2⟩, ⟨"§ 3, stk. 2", "9", 3⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 13, stk. 5", "13", 4⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 2", "19", 0⟩, ⟨"§ 17, stk. 2", "19", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 18, stk. 2", "19", 0⟩, ⟨"§ 19", "17", 0⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20", "16", 2⟩, ⟨"§ 20", "17", 2⟩, ⟨"§ 20", "18", 2⟩, ⟨"§ 22, stk. 1", "9", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 2", "19", 0⟩, ⟨"§ 23, stk. 4", "22", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260119305
