import DkLaw.Basic

namespace DkLaw.D.B20250159105
open DkLaw

def law : Law :=
  ⟨"B20250159105", "/eli/lta/2025/1591", "BEKH",
   "Bekendtgørelse om apotekeres og apotekerkæders aflæggelse af regnskab", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 3", "14", 1⟩, ⟨"§ 3, stk. 3", "5", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 4⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 6", "5", 1⟩, ⟨"§ 7, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 2", "10", 0⟩, ⟨"§ 8", "5", 1⟩, ⟨"§ 9", "5", 1⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 2", "6", 1⟩, ⟨"§ 11, stk. 3", "6", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 12", "6", 1⟩, ⟨"§ 12", "11", 3⟩, ⟨"§ 13, stk. 2", "6", 0⟩, ⟨"§ 14, stk. 2", "1", 3⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 24", "22", 0⟩, ⟨"§ 24", "23", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26", "25", 0⟩, ⟨"§ 26", "22", 0⟩, ⟨"§ 27, stk. 1", "23", 0⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 28", "22", 0⟩, ⟨"§ 29", "1", 0⟩, ⟨"§ 29", "2", 1⟩, ⟨"§ 29", "2", 2⟩, ⟨"§ 29", "3", 0⟩, ⟨"§ 29", "9", 0⟩, ⟨"§ 29", "14", 0⟩, ⟨"§ 29", "28", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250159105
