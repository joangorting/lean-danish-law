import DkLaw.Basic

namespace DkLaw.D.B20190109905
open DkLaw

def law : Law :=
  ⟨"B20190109905", "/eli/lta/2019/1099", "BEKH",
   "Bekendtgørelse om egnsteatre", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 9, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 8, []⟩ .leaf))) "20" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 2, stk. 8", "2", 5⟩, ⟨"§ 2, stk. 8", "2", 6⟩, ⟨"§ 4", "24", 5⟩, ⟨"§ 4", "24", 6⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 6, stk. 2", "17", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "15", 0⟩, ⟨"§ 7, stk. 2", "17", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 10, stk. 4", "6", 3⟩, ⟨"§ 10, stk. 5", "6", 2⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 12, stk. 1", "13", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 14", "2", 6⟩, ⟨"§ 14", "2", 7⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 15, stk. 4", "18", 0⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 16, stk. 1", "8", 4⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 4", "18", 2⟩, ⟨"§ 19, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 3", "1", 0⟩, ⟨"§ 19, stk. 3", "17", 0⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 21, stk. 4", "21", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 24, stk. 5", "stk_out_of_range"⟩, ⟨"§ 4", "§ 24, stk. 6", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190109905
