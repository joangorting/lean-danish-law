import DkLaw.Basic

namespace DkLaw.D.B20260000205
open DkLaw

def law : Law :=
  ⟨"B20260000205", "/eli/lta/2026/2", "BEKH",
   "Bekendtgørelse om økonomiske og administrative forhold for modtagere af driftstilskud for 2026 fra Social- og Boligministeriet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 12, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node .leaf "23" ⟨"active", 9, []⟩ .leaf)) "24" ⟨"active", 7, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 4, []⟩ .leaf) "31" ⟨"active", 2, []⟩ .leaf)))) "32" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "33" ⟨"active", 4, []⟩ .leaf) "34" ⟨"active", 2, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 2, []⟩ (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf)) "39" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "40" ⟨"active", 2, []⟩ .leaf) "41" ⟨"active", 1, []⟩ (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf))) "44" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "45" ⟨"active", 2, []⟩ .leaf) "46" ⟨"active", 2, []⟩ .leaf) "47" ⟨"active", 1, []⟩ (.node (.node .leaf "48" ⟨"active", 1, []⟩ .leaf) "49" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "50" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 12, []⟩ (.node (.node .leaf "8" ⟨"active", 9, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "15", 0⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 9", "15", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 22, stk. 4", "24", 0⟩, ⟨"§ 22, stk. 4", "32", 0⟩, ⟨"§ 22, stk. 4", "38", 0⟩, ⟨"§ 22, stk. 6", "21", 2⟩, ⟨"§ 22, stk. 6", "21", 3⟩, ⟨"§ 22, stk. 6", "21", 6⟩, ⟨"§ 22, stk. 6", "21", 8⟩, ⟨"§ 22, stk. 6", "21", 11⟩, ⟨"§ 22, stk. 6", "21", 12⟩, ⟨"§ 23, stk. 1", "24", 0⟩, ⟨"§ 23, stk. 1", "25", 0⟩, ⟨"§ 23, stk. 1", "31", 0⟩, ⟨"§ 23, stk. 2", "24", 0⟩, ⟨"§ 24, stk. 1", "22", 0⟩, ⟨"§ 24, stk. 1", "32", 0⟩, ⟨"§ 25, stk. 1", "32", 0⟩, ⟨"§ 25, stk. 1", "26", 0⟩, ⟨"§ 25, stk. 1", "31", 0⟩, ⟨"§ 25, stk. 2", "32", 0⟩, ⟨"§ 27, stk. 1", "23", 0⟩, ⟨"§ 32, stk. 1", "22", 0⟩, ⟨"§ 32, stk. 1", "24", 0⟩, ⟨"§ 32, stk. 1", "33", 0⟩, ⟨"§ 32, stk. 1", "38", 0⟩, ⟨"§ 32, stk. 3", "33", 0⟩, ⟨"§ 32, stk. 3", "38", 0⟩, ⟨"§ 34, stk. 1", "24", 0⟩, ⟨"§ 49, stk. 2", "49", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260000205
