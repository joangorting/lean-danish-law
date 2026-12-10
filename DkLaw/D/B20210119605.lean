import DkLaw.Basic

namespace DkLaw.D.B20210119605
open DkLaw

def law : Law :=
  ⟨"B20210119605", "/eli/lta/2021/1196", "BEKH",
   "Bekendtgørelse om kompensation som følge af forurening og gener fra visse arbejder i forbindelse med anlæg af Femern Bælt-tunnelen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 2", "2", 1⟩, ⟨"§ 6, stk. 1", "4", 5⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "9", 0⟩, ⟨"§ 7", "10", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "8", 0⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 1", "6", 2⟩, ⟨"§ 11, stk. 1", "6", 3⟩, ⟨"§ 11, stk. 1", "6", 4⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12", "11", 2⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 1", "11", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "4", 5⟩, ⟨"§ 14, stk. 3", "6", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210119605
