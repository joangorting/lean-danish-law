import DkLaw.Basic

namespace DkLaw.D.B20240148305
open DkLaw

def law : Law :=
  ⟨"B20240148305", "/eli/lta/2024/1483", "BEKH",
   "Bekendtgørelse om puljefiskeri", "Puljebekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "10", 2⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 10, stk. 1", "2", 0⟩, ⟨"§ 10, stk. 2", "11", 0⟩, ⟨"§ 10, stk. 3", "10", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 1", "2", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 5", "16", 1⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 19, stk. 1", "2", 0⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 19, stk. 1", "6", 1⟩, ⟨"§ 19, stk. 1", "7", 1⟩, ⟨"§ 19, stk. 1", "9", 2⟩, ⟨"§ 19, stk. 1", "17", 1⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 1", "10", 2⟩, ⟨"§ 19, stk. 1", "11", 0⟩, ⟨"§ 19, stk. 1", "12", 2⟩, ⟨"§ 19, stk. 1", "12", 3⟩, ⟨"§ 19, stk. 1", "13", 2⟩, ⟨"§ 19, stk. 1", "14", 3⟩, ⟨"§ 19, stk. 1", "14", 4⟩, ⟨"§ 19, stk. 1", "14", 5⟩, ⟨"§ 19, stk. 1", "15", 2⟩, ⟨"§ 19, stk. 1", "16", 2⟩, ⟨"§ 19, stk. 1", "17", 2⟩, ⟨"§ 19, stk. 1", "17", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240148305
