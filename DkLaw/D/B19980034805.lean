import DkLaw.Basic

namespace DkLaw.D.B19980034805
open DkLaw

def law : Law :=
  ⟨"B19980034805", "/eli/lta/1998/348", "BEKH",
   "Bekendtgørelse om bedriftværn", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 2", "1", 2⟩, ⟨"§ 4, stk. 1", "6", 1⟩, ⟨"§ 4, stk. 1", "6", 2⟩, ⟨"§ 4, stk. 1", "11", 0⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 2", "9", 1⟩, ⟨"§ 8, stk. 2", "9", 2⟩, ⟨"§ 9, stk. 1", "5", 2⟩, ⟨"§ 9, stk. 2", "5", 2⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "6", 1⟩, ⟨"§ 10, stk. 1", "6", 2⟩, ⟨"§ 10, stk. 2", "4", 4⟩, ⟨"§ 10, stk. 2", "6", 1⟩, ⟨"§ 11, stk. 1", "4", 2⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "10", 2⟩, ⟨"§ 12, stk. 1", "11", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13", "2", 0⟩, ⟨"§ 15, stk. 2", "1", 2⟩, ⟨"§ 17, stk. 1", "4", 2⟩, ⟨"§ 17, stk. 2", "6", 2⟩, ⟨"§ 17, stk. 2", "6", 3⟩, ⟨"§ 17, stk. 2", "11", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "2", 0⟩, ⟨"§ 20, stk. 1", "1", 2⟩, ⟨"§ 20, stk. 1", "4", 1⟩, ⟨"§ 20, stk. 1", "4", 2⟩, ⟨"§ 20, stk. 1", "4", 3⟩, ⟨"§ 20, stk. 1", "4", 4⟩, ⟨"§ 20, stk. 1", "8", 1⟩, ⟨"§ 20, stk. 1", "9", 2⟩, ⟨"§ 20, stk. 1", "11", 2⟩, ⟨"§ 20, stk. 1", "12", 2⟩, ⟨"§ 20, stk. 1", "12", 3⟩, ⟨"§ 20, stk. 1", "17", 1⟩, ⟨"§ 20, stk. 1", "18", 0⟩, ⟨"§ 21", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6, stk. 2", "§ 5, stk. 2", "stk_out_of_range"⟩, ⟨"§ 9, stk. 1", "§ 5, stk. 2", "stk_out_of_range"⟩, ⟨"§ 9, stk. 2", "§ 5, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19980034805
