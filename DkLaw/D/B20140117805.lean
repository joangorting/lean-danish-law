import DkLaw.Basic

namespace DkLaw.D.B20140117805
open DkLaw

def law : Law :=
  ⟨"B20140117805", "/eli/lta/2014/1178", "BEKH",
   "Bekendtgørelse om måleteknisk kontrol med målere, der anvendes til måling af forbrug af køleenergi i fjernkøleanlæg og centralkøleanlæg", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "11", 0⟩, ⟨"§ 7, stk. 2", "11", 2⟩, ⟨"§ 7, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "5", 2⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "16", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "5", 0⟩, ⟨"§ 17, stk. 3", "3", 0⟩, ⟨"§ 17, stk. 3", "4", 0⟩, ⟨"§ 17, stk. 4", "6", 0⟩, ⟨"§ 17, stk. 4", "16", 0⟩, ⟨"§ 20, stk. 1", "7", 2⟩, ⟨"§ 20, stk. 1", "8", 0⟩, ⟨"§ 20, stk. 1", "9", 0⟩, ⟨"§ 20, stk. 1", "10", 2⟩, ⟨"§ 20, stk. 1", "10", 3⟩, ⟨"§ 20, stk. 1", "11", 0⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "13", 0⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "18", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140117805
