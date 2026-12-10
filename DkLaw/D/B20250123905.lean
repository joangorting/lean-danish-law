import DkLaw.Basic

namespace DkLaw.D.B20250123905
open DkLaw

def law : Law :=
  ⟨"B20250123905", "/eli/lta/2025/1239", "BEKH",
   "Bekendtgørelse om særlig støtte efter § 87 i lov om aktiv socialpolitik", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 8, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 6", "5", 0⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 2", "6", 2⟩, ⟨"§ 5, stk. 2", "7", 2⟩, ⟨"§ 5, stk. 4", "4", 0⟩, ⟨"§ 5, stk. 4", "5", 0⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 7", "5", 1⟩, ⟨"§ 5, stk. 7", "5", 2⟩, ⟨"§ 5, stk. 7", "5", 3⟩, ⟨"§ 5, stk. 8", "5", 7⟩, ⟨"§ 5, stk. 8", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "11", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "5", 0⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 6", "7", 1⟩, ⟨"§ 7, stk. 6", "7", 2⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 9", "5", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6, stk. 1", "§ 11, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250123905
