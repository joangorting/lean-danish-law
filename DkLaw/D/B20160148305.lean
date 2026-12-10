import DkLaw.Basic

namespace DkLaw.D.B20160148305
open DkLaw

def law : Law :=
  ⟨"B20160148305", "/eli/lta/2016/1483", "BEKH",
   "Bekendtgørelse om en indskyder- og investorgarantiordning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 4, []⟩ (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 8, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 3", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 6, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 2", "2", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 7, stk. 6", "7", 4⟩, ⟨"§ 7, stk. 7", "8", 0⟩, ⟨"§ 7, stk. 7", "9", 0⟩, ⟨"§ 7, stk. 8", "7", 7⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 1", "7", 4⟩, ⟨"§ 8, stk. 2", "9", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 1", "7", 4⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 2", "1", 1⟩, ⟨"§ 9, stk. 2", "7", 4⟩, ⟨"§ 9, stk. 2", "7", 3⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "7", 4⟩, ⟨"§ 10, stk. 2", "7", 4⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 3", "7", 4⟩, ⟨"§ 12, stk. 1", "11", 3⟩, ⟨"§ 13, stk. 1", "1", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 15, stk. 1", "13", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 2", "13", 6⟩, ⟨"§ 16, stk. 5", "13", 6⟩, ⟨"§ 17, stk. 1", "1", 1⟩, ⟨"§ 17, stk. 6", "19", 0⟩, ⟨"§ 21, stk. 1", "1", 1⟩, ⟨"§ 21, stk. 1", "19", 4⟩, ⟨"§ 22", "19", 0⟩, ⟨"§ 23, stk. 1", "1", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "1", 1⟩, ⟨"§ 23, stk. 3", "2", 2⟩, ⟨"§ 23, stk. 4", "23", 3⟩, ⟨"§ 24, stk. 1", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 23, stk. 3", "§ 2, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160148305
