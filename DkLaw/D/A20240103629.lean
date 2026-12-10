import DkLaw.Basic

namespace DkLaw.D.A20240103629
open DkLaw

def law : Law :=
  ⟨"A20240103629", "/eli/lta/2024/1036", "LBKH",
   "Bekendtgørelse af lov om fremme af effektiv energianvendelse og drivhusgasreduktion", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ (.node .leaf "12" ⟨"repealed", 0, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "14 a" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "17 a" ⟨"active", 3, []⟩ (.node .leaf "17 b" ⟨"active", 2, []⟩ .leaf)) "18" ⟨"active", 4, []⟩ (.node (.node .leaf "18 a" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)))) "2 a" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 6, []⟩ .leaf) "21" ⟨"active", 5, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)) "23" ⟨"active", 3, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 3, []⟩ .leaf)) "7 a" ⟨"active", 1, []⟩ (.node (.node .leaf "7 b" ⟨"active", 2, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7 b, stk. 1", "7 a", 0⟩, ⟨"§ 7 b, stk. 2", "7 b", 1⟩, ⟨"§ 9, stk. 2", "19", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "7", 1⟩, ⟨"§ 10, stk. 1", "9", 3⟩, ⟨"§ 10, stk. 1", "9", 4⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 13, stk. 1", "14", 0⟩, ⟨"§ 13, stk. 2", "14", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 14, stk. 3", "13", 0⟩, ⟨"§ 17, stk. 1", "15", 1⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 2", "17 b", 2⟩, ⟨"§ 17 a, stk. 1", "15", 1⟩, ⟨"§ 17 a, stk. 1", "16", 1⟩, ⟨"§ 17 a, stk. 2", "15", 1⟩, ⟨"§ 17 a, stk. 2", "16", 1⟩, ⟨"§ 17 b, stk. 1", "17 a", 0⟩, ⟨"§ 17 b, stk. 2", "17", 0⟩, ⟨"§ 18, stk. 4", "20", 0⟩, ⟨"§ 18 a, stk. 2", "18 a", 1⟩, ⟨"§ 18 a, stk. 3", "18 a", 1⟩, ⟨"§ 20, stk. 1", "7 a", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 4", "17", 2⟩, ⟨"§ 20, stk. 4", "17 a", 3⟩, ⟨"§ 20, stk. 4", "19", 1⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 5", "20", 1⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 1", "9", 3⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 22, stk. 1", "6", 2⟩, ⟨"§ 22, stk. 1", "18", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240103629
