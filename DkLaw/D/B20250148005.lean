import DkLaw.Basic

namespace DkLaw.D.B20250148005
open DkLaw

def law : Law :=
  ⟨"B20250148005", "/eli/lta/2025/1480", "BEKH",
   "Bekendtgørelse om CO2-kvoter til varmeproduktion", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 4, stk. 1", "7", 1⟩, ⟨"§ 4, stk. 1", "7", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 2", "7", 1⟩, ⟨"§ 4, stk. 2", "7", 2⟩, ⟨"§ 4, stk. 2", "4", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 2", "4", 2⟩, ⟨"§ 6, stk. 3", "4", 1⟩, ⟨"§ 6, stk. 3", "4", 2⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 10", "7", 1⟩, ⟨"§ 10", "7", 2⟩, ⟨"§ 11", "3", 5⟩, ⟨"§ 11", "4", 4⟩, ⟨"§ 11", "5", 4⟩, ⟨"§ 11", "6", 3⟩, ⟨"§ 11", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250148005
