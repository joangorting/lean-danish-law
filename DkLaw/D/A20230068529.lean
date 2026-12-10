import DkLaw.Basic

namespace DkLaw.D.A20230068529
open DkLaw

def law : Law :=
  ⟨"A20230068529", "/eli/lta/2023/685", "LBKH",
   "Bekendtgørelse af lov om nationalparker", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 5, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 5, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 3, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)))) "29" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 3, []⟩ .leaf) "31" ⟨"active", 5, []⟩ (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"repealed", 0, []⟩ .leaf)) "34" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 1, []⟩ (.node .leaf "38" ⟨"active", 1, []⟩ .leaf))) "39" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 1, []⟩ (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 3", "7", 0⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 21, stk. 1", "20", 3⟩, ⟨"§ 22, stk. 2", "30", 0⟩, ⟨"§ 23, stk. 1", "21", 2⟩, ⟨"§ 23, stk. 2", "21", 2⟩, ⟨"§ 24, stk. 2", "22", 1⟩, ⟨"§ 24, stk. 2", "21", 2⟩, ⟨"§ 25, stk. 4", "20", 0⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 30, stk. 1", "29", 1⟩, ⟨"§ 31, stk. 1", "29", 1⟩, ⟨"§ 31, stk. 1", "29", 3⟩, ⟨"§ 35", "34", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230068529
