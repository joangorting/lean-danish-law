import DkLaw.Basic

namespace DkLaw.D.B20240096405
open DkLaw

def law : Law :=
  ⟨"B20240096405", "/eli/lta/2024/964", "BEKH",
   "Bekendtgørelse om investeringsstøtte til forsøgsvindmøller på land", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 5, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "11", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "5", 3⟩, ⟨"§ 10, stk. 2", "5", 4⟩, ⟨"§ 10, stk. 2", "7", 1⟩, ⟨"§ 10, stk. 2", "3", 1⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 16, stk. 2", "3", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "7", 0⟩, ⟨"§ 20", "22", 3⟩, ⟨"§ 22, stk. 1", "18", 2⟩, ⟨"§ 22, stk. 1", "22", 3⟩, ⟨"§ 22, stk. 3", "18", 2⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26, stk. 1", "10", 0⟩, ⟨"§ 26, stk. 1", "14", 0⟩, ⟨"§ 26, stk. 1", "16", 0⟩, ⟨"§ 26, stk. 1", "23", 0⟩, ⟨"§ 26, stk. 1", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240096405
