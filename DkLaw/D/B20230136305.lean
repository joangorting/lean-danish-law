import DkLaw.Basic

namespace DkLaw.D.B20230136305
open DkLaw

def law : Law :=
  ⟨"B20230136305", "/eli/lta/2023/1363", "BEKH",
   "Bekendtgørelse om en indefrysningsordning for høje energiregninger for husstande og virksomheder", "Indefrysningsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "9", 0⟩, ⟨"§ 3, stk. 2", "10", 0⟩, ⟨"§ 3, stk. 2", "11", 0⟩, ⟨"§ 3, stk. 2", "14", 0⟩, ⟨"§ 3, stk. 2", "17", 0⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 5", "6", 0⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 6", "3", 2⟩, ⟨"§ 5, stk. 1", "18", 0⟩, ⟨"§ 5, stk. 1", "19", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 7, stk. 2", "7", 3⟩, ⟨"§ 7, stk. 3", "8", 3⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 9, stk. 3", "4", 0⟩, ⟨"§ 10, stk. 4", "4", 0⟩, ⟨"§ 11, stk. 1", "3", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "4", 0⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 2", "4", 0⟩, ⟨"§ 15, stk. 5", "8", 0⟩, ⟨"§ 16, stk. 2", "16", 2⟩, ⟨"§ 16, stk. 2", "16", 5⟩, ⟨"§ 16, stk. 2", "16", 6⟩, ⟨"§ 17, stk. 3", "4", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "18", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 1", "3", 0⟩, ⟨"§ 21, stk. 1", "4", 0⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 22, stk. 1", "7", 0⟩, ⟨"§ 22, stk. 1", "11", 0⟩, ⟨"§ 22, stk. 1", "12", 0⟩, ⟨"§ 22, stk. 3", "22", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 16, stk. 2", "§ 16, stk. 5", "stk_out_of_range"⟩, ⟨"§ 16, stk. 2", "§ 16, stk. 6", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230136305
