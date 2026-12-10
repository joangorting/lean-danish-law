import DkLaw.Basic

namespace DkLaw.D.B20250121705
open DkLaw

def law : Law :=
  ⟨"B20250121705", "/eli/lta/2025/1217", "BEKH",
   "Bekendtgørelse om værdisikring af erstatning og kompensation til minkavlere med mink i 2020", "Værdisikringsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 3", "1", 0⟩, ⟨"§ 3, stk. 4", "9", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250121705
