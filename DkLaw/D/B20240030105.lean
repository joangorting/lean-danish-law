import DkLaw.Basic

namespace DkLaw.D.B20240030105
open DkLaw

def law : Law :=
  ⟨"B20240030105", "/eli/lta/2024/301", "BEKH",
   "Bekendtgørelse om Arbejdsmarkedets Fond for Udstationerede", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 6, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "8", 3⟩, ⟨"§ 8, stk. 5", "6", 3⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 2", "13", 0⟩, ⟨"§ 16, stk. 2", "8", 3⟩, ⟨"§ 17, stk. 1", "6", 3⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 2", "13", 0⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20, stk. 5", "20", 4⟩, ⟨"§ 21, stk. 3", "21", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240030105
