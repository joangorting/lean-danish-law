import DkLaw.Basic

namespace DkLaw.D.A20250028129
open DkLaw

def law : Law :=
  ⟨"A20250028129", "/eli/lta/2025/281", "LBKH",
   "Bekendtgørelse af aktiesparekontoloven", "Aktiesparekontoloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 3, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf)) "30" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 4, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 9, stk. 2", "20", 0⟩, ⟨"§ 9, stk. 3", "13", 2⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 2", "18", 3⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 16, stk. 2", "14", 0⟩, ⟨"§ 16, stk. 2", "18", 0⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17, stk. 2", "13", 0⟩, ⟨"§ 17, stk. 3", "16", 0⟩, ⟨"§ 17, stk. 4", "13", 0⟩, ⟨"§ 17, stk. 4", "16", 0⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 18, stk. 3", "14", 0⟩, ⟨"§ 18, stk. 3", "15", 2⟩, ⟨"§ 20", "14", 0⟩, ⟨"§ 20", "16", 3⟩, ⟨"§ 20", "9", 3⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 24", "20", 0⟩, ⟨"§ 24", "22", 0⟩, ⟨"§ 24", "23", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27, stk. 2", "21", 2⟩, ⟨"§ 27, stk. 3", "1", 2⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 29, stk. 1", "5", 0⟩, ⟨"§ 29, stk. 1", "9", 0⟩, ⟨"§ 29, stk. 1", "11", 2⟩, ⟨"§ 29, stk. 1", "16", 4⟩, ⟨"§ 29, stk. 1", "26", 2⟩, ⟨"§ 30, stk. 1", "29", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 1⟩, ⟨"§ 32, stk. 2", "20", 0⟩, ⟨"§ 32, stk. 3", "23", 0⟩, ⟨"§ 32, stk. 4", "32", 2⟩, ⟨"§ 32, stk. 4", "32", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250028129
