import DkLaw.Basic

namespace DkLaw.D.B20230163805
open DkLaw

def law : Law :=
  ⟨"B20230163805", "/eli/lta/2023/1638", "BEKH",
   "Bekendtgørelse for Grønland om samhandel og eksport af fødevarer og fødevarekontaktmaterialer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 10, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 9", "8", 4⟩, ⟨"§ 11, stk. 1", "4", 1⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 1", "7", 1⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "6", 1⟩, ⟨"§ 12, stk. 1", "7", 1⟩, ⟨"§ 12, stk. 1", "8", 1⟩, ⟨"§ 12, stk. 1", "8", 4⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230163805
