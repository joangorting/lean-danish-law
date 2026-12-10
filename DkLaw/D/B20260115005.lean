import DkLaw.Basic

namespace DkLaw.D.B20260115005
open DkLaw

def law : Law :=
  ⟨"B20260115005", "/eli/lta/2026/1150", "BEKH",
   "Bekendtgørelse om gebyrer og afgifter på Færdselsstyrelsens område", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 2, []⟩ .leaf)) "32" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 2, []⟩ .leaf))) "37" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "40" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 14, stk. 1", "16", 0⟩, ⟨"§ 14, stk. 2", "15", 0⟩, ⟨"§ 14, stk. 2", "16", 0⟩, ⟨"§ 14, stk. 3", "18", 0⟩, ⟨"§ 14, stk. 3", "19", 0⟩, ⟨"§ 14, stk. 3", "21", 0⟩, ⟨"§ 14, stk. 3", "34", 0⟩, ⟨"§ 14, stk. 4", "35", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20", "15", 0⟩, ⟨"§ 20", "16", 0⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 33, stk. 2", "16", 0⟩, ⟨"§ 37", "3", 0⟩, ⟨"§ 37", "6", 2⟩, ⟨"§ 37", "8", 0⟩, ⟨"§ 37", "10", 0⟩, ⟨"§ 37", "15", 0⟩, ⟨"§ 37", "18", 1⟩, ⟨"§ 38", "13", 0⟩, ⟨"§ 39", "34", 0⟩, ⟨"§ 40", "22", 0⟩, ⟨"§ 40", "26", 0⟩, ⟨"§ 40", "28", 0⟩, ⟨"§ 40", "30", 0⟩, ⟨"§ 40", "32", 0⟩, ⟨"§ 40", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260115005
