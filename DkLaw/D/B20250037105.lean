import DkLaw.Basic

namespace DkLaw.D.B20250037105
open DkLaw

def law : Law :=
  ⟨"B20250037105", "/eli/lta/2025/371", "BEKH",
   "Bekendtgørelse om opgørelse af normering i privatinstitutioner", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 6, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 2", "1", 2⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 1", "1", 2⟩, ⟨"§ 6, stk. 2", "10", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 1", "6", 2⟩, ⟨"§ 8, stk. 1", "6", 3⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "6", 1⟩, ⟨"§ 9, stk. 1", "6", 2⟩, ⟨"§ 9, stk. 1", "6", 3⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "11", 0⟩, ⟨"§ 9, stk. 3", "12", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "6", 2⟩, ⟨"§ 10, stk. 2", "6", 2⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 2", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 12, stk. 2", "4", 0⟩, ⟨"§ 13", "4", 0⟩, ⟨"§ 13", "1", 0⟩, ⟨"§ 14, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250037105
