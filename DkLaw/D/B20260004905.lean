import DkLaw.Basic

namespace DkLaw.D.B20260004905
open DkLaw

def law : Law :=
  ⟨"B20260004905", "/eli/lta/2026/49", "BEKH",
   "Bekendtgørelse om Fonden for Plantebaserede Fødevarer", "Plantefondsbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 7, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 6, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 6, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 4, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)))) "30" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "32" ⟨"active", 7, []⟩ .leaf) "33" ⟨"active", 2, []⟩ (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 3, []⟩ .leaf) "39" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 4, []⟩ .leaf))) "41" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf) "44" ⟨"active", 3, []⟩ (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10, stk. 3", "9", 2⟩, ⟨"§ 11, stk. 1", "9", 2⟩, ⟨"§ 12", "2", 0⟩, ⟨"§ 13, stk. 2", "10", 2⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 13, stk. 2", "20", 0⟩, ⟨"§ 14, stk. 2", "29", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 6", "20", 0⟩, ⟨"§ 24, stk. 2", "12", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 28, stk. 4", "12", 0⟩, ⟨"§ 28, stk. 4", "28", 3⟩, ⟨"§ 30, stk. 1", "31", 0⟩, ⟨"§ 30, stk. 2", "32", 1⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 31, stk. 1", "33", 0⟩, ⟨"§ 31, stk. 1", "32", 2⟩, ⟨"§ 31, stk. 2", "42", 0⟩, ⟨"§ 31, stk. 3", "42", 0⟩, ⟨"§ 32, stk. 5", "31", 3⟩, ⟨"§ 32, stk. 6", "32", 1⟩, ⟨"§ 33, stk. 1", "31", 0⟩, ⟨"§ 33, stk. 1", "32", 0⟩, ⟨"§ 36, stk. 4", "32", 7⟩, ⟨"§ 36, stk. 4", "41", 0⟩, ⟨"§ 36, stk. 4", "42", 0⟩, ⟨"§ 40, stk. 1", "41", 0⟩, ⟨"§ 44, stk. 3", "24", 2⟩, ⟨"§ 44, stk. 3", "28", 4⟩, ⟨"§ 46, stk. 4", "31", 0⟩, ⟨"§ 46, stk. 4", "32", 0⟩, ⟨"§ 46, stk. 4", "33", 0⟩, ⟨"§ 46, stk. 4", "37", 0⟩, ⟨"§ 46, stk. 4", "42", 0⟩, ⟨"§ 46, stk. 4", "43", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260004905
