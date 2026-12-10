import DkLaw.Basic

namespace DkLaw.D.B20210119705
open DkLaw

def law : Law :=
  ⟨"B20210119705", "/eli/lta/2021/1197", "BEKH",
   "Bekendtgørelse om forurening og gener fra visse arbejder i forbindelse med anlæg af Femern Bælt-tunnelen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "12", 0⟩, ⟨"§ 2", "13", 3⟩, ⟨"§ 2", "18", 0⟩, ⟨"§ 3", "3", 1⟩, ⟨"§ 4, stk. 3", "9", 1⟩, ⟨"§ 5", "6", 1⟩, ⟨"§ 5", "6", 2⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 1", "6", 1⟩, ⟨"§ 10, stk. 1", "6", 2⟩, ⟨"§ 10, stk. 3", "5", 0⟩, ⟨"§ 14", "11", 0⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 15", "6", 1⟩, ⟨"§ 15", "6", 2⟩, ⟨"§ 15", "8", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 16", "6", 1⟩, ⟨"§ 16", "6", 2⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 1", "6", 1⟩, ⟨"§ 17, stk. 1", "6", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18", "6", 1⟩, ⟨"§ 18", "6", 2⟩, ⟨"§ 19", "6", 1⟩, ⟨"§ 19", "6", 2⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "6", 0⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "10", 0⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 1", "13", 1⟩, ⟨"§ 21, stk. 1", "13", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210119705
