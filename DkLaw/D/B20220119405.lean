import DkLaw.Basic

namespace DkLaw.D.B20220119405
open DkLaw

def law : Law :=
  ⟨"B20220119405", "/eli/lta/2022/1194", "BEKH",
   "Bekendtgørelse om forsyningspligtydelser", "Forsyningspligtbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "3", 0⟩, ⟨"§ 1", "5", 0⟩, ⟨"§ 1", "6", 0⟩, ⟨"§ 2", "7", 0⟩, ⟨"§ 2", "10", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 4", "6", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 3", "1", 0⟩, ⟨"§ 12, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13", "7", 0⟩, ⟨"§ 14, stk. 1", "8", 1⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 2", "3", 0⟩, ⟨"§ 14, stk. 2", "4", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 4⟩, ⟨"§ 17", "3", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 21, stk. 2", "18", 2⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 22, stk. 1", "21", 1⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "21", 1⟩, ⟨"§ 22, stk. 4", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 3⟩, ⟨"§ 23", "3", 0⟩, ⟨"§ 23", "5", 0⟩, ⟨"§ 23", "6", 0⟩, ⟨"§ 24, stk. 1", "15", 1⟩, ⟨"§ 24, stk. 1", "15", 3⟩, ⟨"§ 24, stk. 1", "15", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220119405
