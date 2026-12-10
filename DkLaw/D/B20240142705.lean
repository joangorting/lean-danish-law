import DkLaw.Basic

namespace DkLaw.D.B20240142705
open DkLaw

def law : Law :=
  ⟨"B20240142705", "/eli/lta/2024/1427", "BEKH",
   "Bekendtgørelse om Finanstilsynets certificering af statsautoriserede revisorer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 1", "10", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "3", 1⟩, ⟨"§ 2, stk. 2", "4", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 4, stk. 1", "2", 3⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 1", "2", 4⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 4", "2", 3⟩, ⟨"§ 4, stk. 4", "2", 1⟩, ⟨"§ 4, stk. 4", "2", 2⟩, ⟨"§ 5, stk. 1", "1", 3⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "9", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 2", "5", 3⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "4", 3⟩, ⟨"§ 6, stk. 3", "9", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 9, stk. 2", "4", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 10", "1", 3⟩, ⟨"§ 10", "1", 4⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240142705
