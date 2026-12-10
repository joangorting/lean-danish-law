import DkLaw.Basic

namespace DkLaw.D.B20250037205
open DkLaw

def law : Law :=
  ⟨"B20250037205", "/eli/lta/2025/372", "BEKH",
   "Bekendtgørelse om opgørelse af normering i kommunale og selvejende daginstitutioner mv.", "Normeringsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "9", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "9", 2⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 5", "4", 1⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 3", "4", 1⟩, ⟨"§ 8", "4", 1⟩, ⟨"§ 9, stk. 1", "4", 3⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "4", 4⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 2", "2", 0⟩, ⟨"§ 10, stk. 4", "2", 0⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 2", "2", 0⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 12, stk. 1", "2", 0⟩, ⟨"§ 12, stk. 2", "2", 0⟩, ⟨"§ 12, stk. 2", "11", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250037205
