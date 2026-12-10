import DkLaw.Basic

namespace DkLaw.D.B20240127005
open DkLaw

def law : Law :=
  ⟨"B20240127005", "/eli/lta/2024/1270", "BEKH",
   "Bekendtgørelse om biologiske agenser og arbejdsmiljø", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "3", 0⟩, ⟨"§ 1, stk. 4", "6", 2⟩, ⟨"§ 1, stk. 4", "7", 0⟩, ⟨"§ 1, stk. 4", "10", 0⟩, ⟨"§ 1, stk. 4", "16", 0⟩, ⟨"§ 3, stk. 3", "6", 0⟩, ⟨"§ 3, stk. 3", "10", 0⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 2", "1", 2⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 2", "3", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 15, stk. 2", "3", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 15, stk. 5", "1", 2⟩, ⟨"§ 15, stk. 5", "3", 0⟩, ⟨"§ 16", "1", 2⟩, ⟨"§ 16", "3", 0⟩, ⟨"§ 19, stk. 1", "3", 0⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "11", 1⟩, ⟨"§ 19, stk. 1", "11", 2⟩, ⟨"§ 19, stk. 1", "12", 1⟩, ⟨"§ 19, stk. 1", "13", 0⟩, ⟨"§ 19, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 2", "3", 0⟩, ⟨"§ 19, stk. 2", "5", 0⟩, ⟨"§ 19, stk. 2", "6", 0⟩, ⟨"§ 19, stk. 2", "10", 0⟩, ⟨"§ 19, stk. 2", "11", 1⟩, ⟨"§ 19, stk. 2", "11", 2⟩, ⟨"§ 19, stk. 2", "12", 1⟩, ⟨"§ 19, stk. 2", "13", 0⟩, ⟨"§ 19, stk. 2", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240127005
