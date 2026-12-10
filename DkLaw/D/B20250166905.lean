import DkLaw.Basic

namespace DkLaw.D.B20250166905
open DkLaw

def law : Law :=
  ⟨"B20250166905", "/eli/lta/2025/1669", "BEKH",
   "Bekendtgørelse om indsatsprogrammer for vandområdedistrikter", "Indsatsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 6", "7", 1⟩, ⟨"§ 7, stk. 6", "7", 2⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 8, stk. 7", "8", 2⟩, ⟨"§ 8, stk. 7", "8", 3⟩, ⟨"§ 8, stk. 7", "8", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250166905
