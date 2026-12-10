import DkLaw.Basic

namespace DkLaw.D.B20230136705
open DkLaw

def law : Law :=
  ⟨"B20230136705", "/eli/lta/2023/1367", "BEKH",
   "Bekendtgørelse om kommunalbestyrelsens opkrævning af tilbagebetalingskrav efter lov om social service og barnets lov", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "5", 0⟩, ⟨"§ 4", "7", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 2⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 2", "6", 2⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 8, stk. 2", "6", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230136705
