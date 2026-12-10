import DkLaw.Basic

namespace DkLaw.D.B20150120105
open DkLaw

def law : Law :=
  ⟨"B20150120105", "/eli/lta/2015/1201", "BEKH",
   "Bekendtgørelse om samarbejde om sikkerhed og sundhed i forbindelse med offshore olie- og gasaktiviteter m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 9, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 4, []⟩ (.node .leaf "27" ⟨"active", 3, []⟩ .leaf)))) "28" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf)) "32" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 3, []⟩ .leaf))) "37" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "40" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 2, stk. 3", "36", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "13", 0⟩, ⟨"§ 10, stk. 3", "13", 0⟩, ⟨"§ 11, stk. 2", "13", 0⟩, ⟨"§ 11, stk. 6", "23", 5⟩, ⟨"§ 13, stk. 2", "24", 4⟩, ⟨"§ 14, stk. 2", "36", 3⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 1", "13", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 20, stk. 2", "19", 0⟩, ⟨"§ 20, stk. 2", "24", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21", "1", 0⟩, ⟨"§ 22", "24", 2⟩, ⟨"§ 22", "24", 3⟩, ⟨"§ 22", "24", 4⟩, ⟨"§ 22", "24", 9⟩, ⟨"§ 23", "19", 0⟩, ⟨"§ 23", "19", 1⟩, ⟨"§ 24, stk. 1", "7", 0⟩, ⟨"§ 24, stk. 1", "13", 0⟩, ⟨"§ 24, stk. 1", "19", 0⟩, ⟨"§ 24, stk. 4", "24", 1⟩, ⟨"§ 26, stk. 1", "7", 0⟩, ⟨"§ 26, stk. 1", "13", 0⟩, ⟨"§ 26, stk. 1", "19", 0⟩, ⟨"§ 27, stk. 2", "36", 3⟩, ⟨"§ 30", "10", 0⟩, ⟨"§ 30", "8", 0⟩, ⟨"§ 33, stk. 1", "32", 2⟩, ⟨"§ 33, stk. 2", "32", 0⟩, ⟨"§ 35", "32", 0⟩, ⟨"§ 35", "34", 0⟩, ⟨"§ 39, stk. 1", "5", 2⟩, ⟨"§ 39, stk. 1", "6", 0⟩, ⟨"§ 39, stk. 1", "7", 0⟩, ⟨"§ 39, stk. 1", "14", 3⟩, ⟨"§ 39, stk. 1", "14", 4⟩, ⟨"§ 39, stk. 1", "24", 1⟩, ⟨"§ 39, stk. 1", "26", 1⟩, ⟨"§ 39, stk. 1", "27", 0⟩, ⟨"§ 39, stk. 1", "36", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 6", "§ 23, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150120105
