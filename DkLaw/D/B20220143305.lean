import DkLaw.Basic

namespace DkLaw.D.B20220143305
open DkLaw

def law : Law :=
  ⟨"B20220143305", "/eli/lta/2022/1433", "BEKH",
   "Bekendtgørelse om eksport af fødevarer og fødevarekontaktmaterialer", "Fødevareeksportbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 9, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 8", "7", 4⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "5", 1⟩, ⟨"§ 13, stk. 1", "6", 1⟩, ⟨"§ 13, stk. 1", "7", 1⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 1", "7", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220143305
