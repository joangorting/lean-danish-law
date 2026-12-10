import DkLaw.Basic

namespace DkLaw.D.A20250108029
open DkLaw

def law : Law :=
  ⟨"A20250108029", "/eli/lta/2025/1080", "LBKH",
   "Bekendtgørelse af lov om erstatningsansvar", "Erstatningsansvarsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf) "14 a" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 3, [2, 3]⟩ .leaf) "19" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "24 a" ⟨"active", 1, []⟩ .leaf) "24 b" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 5, []⟩ .leaf)) "26 a" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1 a", "1", 1⟩, ⟨"§ 1 a", "4", 2⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "10", 0⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 2", "9", 0⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "4", 1⟩, ⟨"§ 15, stk. 1", "6", 2⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "13", 1⟩, ⟨"§ 15, stk. 1", "14 a", 0⟩, ⟨"§ 15, stk. 3", "16", 1⟩, ⟨"§ 15, stk. 3", "7", 0⟩, ⟨"§ 15, stk. 3", "14", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "22", 2⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 21", "19", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 2", "19", 1⟩, ⟨"§ 25, stk. 2", "19", 2⟩, ⟨"§ 25, stk. 2", "21", 0⟩, ⟨"§ 25, stk. 2", "20", 0⟩, ⟨"§ 26, stk. 5", "18", 0⟩, ⟨"§ 26, stk. 5", "26 a", 0⟩, ⟨"§ 26, stk. 5", "26", 1⟩, ⟨"§ 26, stk. 5", "26", 2⟩, ⟨"§ 26, stk. 5", "26", 3⟩, ⟨"§ 26, stk. 5", "26", 4⟩, ⟨"§ 26 a, stk. 2", "26 a", 1⟩, ⟨"§ 27, stk. 1", "1", 0⟩, ⟨"§ 27, stk. 1", "16", 0⟩, ⟨"§ 27, stk. 1", "24", 2⟩, ⟨"§ 27, stk. 1", "26", 0⟩, ⟨"§ 27, stk. 1", "26 a", 0⟩, ⟨"§ 27, stk. 2", "17", 1⟩, ⟨"§ 27, stk. 2", "19", 1⟩, ⟨"§ 27, stk. 2", "19", 3⟩, ⟨"§ 27, stk. 2", "20", 0⟩, ⟨"§ 27, stk. 2", "22", 2⟩, ⟨"§ 27, stk. 2", "23", 0⟩, ⟨"§ 27, stk. 2", "24", 1⟩, ⟨"§ 27, stk. 2", "24 a", 0⟩, ⟨"§ 27, stk. 2", "24 b", 1⟩, ⟨"§ 27, stk. 2", "25", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250108029
