import DkLaw.Basic

namespace DkLaw.D.B20240015805
open DkLaw

def law : Law :=
  ⟨"B20240015805", "/eli/lta/2024/158", "BEKH",
   "Bekendtgørelse om optagelse på folketingsvalglisten af personer, der har valgret uanset ophold i udlandet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 5, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 2, stk. 2", "2", 4⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "2", 1⟩, ⟨"§ 8", "2", 2⟩, ⟨"§ 9, stk. 1", "2", 2⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 11", "4", 2⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 4", "2", 0⟩, ⟨"§ 17, stk. 1", "7", 0⟩, ⟨"§ 19, stk. 1", "2", 1⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "7", 0⟩, ⟨"§ 19, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 1", "2", 4⟩, ⟨"§ 20, stk. 1", "2", 3⟩, ⟨"§ 21, stk. 1", "15", 0⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 21, stk. 2", "16", 0⟩, ⟨"§ 21, stk. 3", "20", 0⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 1", "20", 0⟩, ⟨"§ 22, stk. 2", "21", 0⟩, ⟨"§ 22, stk. 3", "15", 0⟩, ⟨"§ 22, stk. 3", "19", 0⟩, ⟨"§ 22, stk. 3", "21", 4⟩, ⟨"§ 22, stk. 4", "16", 0⟩, ⟨"§ 22, stk. 4", "20", 0⟩, ⟨"§ 23, stk. 1", "15", 3⟩, ⟨"§ 23, stk. 1", "16", 3⟩, ⟨"§ 23, stk. 1", "17", 2⟩, ⟨"§ 23, stk. 1", "18", 3⟩, ⟨"§ 23, stk. 1", "19", 3⟩, ⟨"§ 23, stk. 1", "20", 3⟩, ⟨"§ 24, stk. 1", "22", 0⟩, ⟨"§ 24, stk. 1", "25", 0⟩, ⟨"§ 25, stk. 1", "25", 2⟩, ⟨"§ 25, stk. 1", "25", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240015805
