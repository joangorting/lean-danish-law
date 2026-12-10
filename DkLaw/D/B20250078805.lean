import DkLaw.Basic

namespace DkLaw.D.B20250078805
open DkLaw

def law : Law :=
  ⟨"B20250078805", "/eli/lta/2025/788", "BEKH",
   "Bekendtgørelse om nemkonto", "Nemkontobekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "10", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "10", 2⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 7, stk. 1", "9", 3⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 3", "10", 2⟩, ⟨"§ 7, stk. 3", "9", 1⟩, ⟨"§ 8, stk. 2", "9", 3⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "10", 2⟩, ⟨"§ 8, stk. 4", "9", 1⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 9, stk. 2", "7", 2⟩, ⟨"§ 10, stk. 1", "4", 1⟩, ⟨"§ 10, stk. 1", "6", 1⟩, ⟨"§ 10, stk. 2", "4", 1⟩, ⟨"§ 10, stk. 2", "6", 2⟩, ⟨"§ 10, stk. 2", "7", 1⟩, ⟨"§ 10, stk. 2", "7", 2⟩, ⟨"§ 10, stk. 2", "8", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 14", "19", 0⟩, ⟨"§ 14", "20", 0⟩, ⟨"§ 15, stk. 1", "22", 0⟩, ⟨"§ 16, stk. 2", "23", 1⟩, ⟨"§ 16, stk. 2", "23", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 2", "19", 0⟩, ⟨"§ 18, stk. 2", "20", 0⟩, ⟨"§ 21, stk. 2", "13", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "15", 5⟩, ⟨"§ 23, stk. 1", "15", 0⟩, ⟨"§ 23, stk. 1", "16", 0⟩, ⟨"§ 24, stk. 1", "24", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250078805
