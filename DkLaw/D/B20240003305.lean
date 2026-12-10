import DkLaw.Basic

namespace DkLaw.D.B20240003305
open DkLaw

def law : Law :=
  ⟨"B20240003305", "/eli/lta/2024/33", "BEKH",
   "Bekendtgørelse om brevstemmeafgivning i vælgerens hjem", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 8, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "10", 0⟩, ⟨"§ 3, stk. 1", "21", 1⟩, ⟨"§ 3, stk. 1", "21", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 13, stk. 2", "19", 1⟩, ⟨"§ 13, stk. 2", "19", 2⟩, ⟨"§ 13, stk. 2", "19", 3⟩, ⟨"§ 13, stk. 3", "19", 2⟩, ⟨"§ 13, stk. 3", "19", 3⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17", "14", 0⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 2⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 19, stk. 5", "19", 2⟩, ⟨"§ 19, stk. 5", "19", 3⟩, ⟨"§ 19, stk. 5", "19", 4⟩, ⟨"§ 19, stk. 8", "13", 0⟩, ⟨"§ 19, stk. 8", "14", 0⟩, ⟨"§ 19, stk. 8", "19", 2⟩, ⟨"§ 19, stk. 8", "19", 3⟩, ⟨"§ 19, stk. 8", "19", 7⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240003305
