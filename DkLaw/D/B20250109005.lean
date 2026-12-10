import DkLaw.Basic

namespace DkLaw.D.B20250109005
open DkLaw

def law : Law :=
  ⟨"B20250109005", "/eli/lta/2025/1090", "BEKH",
   "Bekendtgørelse om godkendelse af projekter for fjernkølingsanlæg", "Kølebekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "22", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 1", "2", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 4", "23", 0⟩, ⟨"§ 16", "13", 0⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 21", "22", 0⟩, ⟨"§ 21", "23", 0⟩, ⟨"§ 22", "7", 3⟩, ⟨"§ 23, stk. 1", "14", 4⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24", "22", 0⟩, ⟨"§ 24", "23", 0⟩, ⟨"§ 25, stk. 3", "25", 2⟩, ⟨"§ 26", "25", 0⟩, ⟨"§ 27, stk. 1", "6", 1⟩, ⟨"§ 27, stk. 1", "13", 0⟩, ⟨"§ 27, stk. 1", "20", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250109005
