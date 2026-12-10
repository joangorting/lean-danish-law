import DkLaw.Basic

namespace DkLaw.D.B20250062105
open DkLaw

def law : Law :=
  ⟨"B20250062105", "/eli/lta/2025/621", "BEKH",
   "Bekendtgørelse om risikostyring og sikkerhed i telesektoren", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 7, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "5", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 17", "5", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 3", "2", 0⟩, ⟨"§ 19, stk. 4", "2", 0⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 21", "2", 1⟩, ⟨"§ 21", "9", 0⟩, ⟨"§ 21", "10", 0⟩, ⟨"§ 21", "13", 2⟩, ⟨"§ 21", "17", 0⟩, ⟨"§ 21", "5", 1⟩, ⟨"§ 21", "13", 3⟩, ⟨"§ 22", "2", 0⟩, ⟨"§ 23, stk. 1", "2", 0⟩, ⟨"§ 23, stk. 1", "6", 0⟩, ⟨"§ 23, stk. 1", "8", 0⟩, ⟨"§ 23, stk. 1", "9", 0⟩, ⟨"§ 23, stk. 1", "10", 1⟩, ⟨"§ 23, stk. 1", "10", 2⟩, ⟨"§ 23, stk. 1", "10", 3⟩, ⟨"§ 23, stk. 1", "10", 4⟩, ⟨"§ 23, stk. 1", "10", 5⟩, ⟨"§ 23, stk. 1", "10", 6⟩, ⟨"§ 23, stk. 1", "11", 0⟩, ⟨"§ 23, stk. 1", "12", 0⟩, ⟨"§ 23, stk. 1", "13", 2⟩, ⟨"§ 23, stk. 1", "13", 3⟩, ⟨"§ 23, stk. 1", "14", 0⟩, ⟨"§ 23, stk. 1", "20", 0⟩, ⟨"§ 23, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 1", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250062105
