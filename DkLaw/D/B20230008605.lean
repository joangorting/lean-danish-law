import DkLaw.Basic

namespace DkLaw.D.B20230008605
open DkLaw

def law : Law :=
  ⟨"B20230008605", "/eli/lta/2023/86", "BEKH",
   "Bekendtgørelse om obligatorisk sundhedsrådgivning for minkbesætninger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 12", "14", 0⟩, ⟨"§ 13, stk. 1", "14", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 19, stk. 3", "16", 0⟩, ⟨"§ 21, stk. 2", "19", 0⟩, ⟨"§ 22", "11", 2⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 22", "21", 2⟩, ⟨"§ 23, stk. 1", "4", 1⟩, ⟨"§ 23, stk. 1", "5", 1⟩, ⟨"§ 23, stk. 1", "5", 3⟩, ⟨"§ 23, stk. 1", "6", 0⟩, ⟨"§ 23, stk. 1", "7", 2⟩, ⟨"§ 23, stk. 1", "8", 0⟩, ⟨"§ 23, stk. 1", "10", 2⟩, ⟨"§ 23, stk. 1", "11", 1⟩, ⟨"§ 23, stk. 1", "11", 3⟩, ⟨"§ 23, stk. 1", "12", 0⟩, ⟨"§ 23, stk. 1", "13", 1⟩, ⟨"§ 23, stk. 1", "13", 2⟩, ⟨"§ 23, stk. 1", "13", 4⟩, ⟨"§ 23, stk. 1", "14", 0⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 2", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230008605
