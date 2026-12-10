import DkLaw.Basic

namespace DkLaw.D.B20250137705
open DkLaw

def law : Law :=
  ⟨"B20250137705", "/eli/lta/2025/1377", "BEKH",
   "Bekendtgørelse om produktionsafgift på frugt og gartneriprodukter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 3⟩, ⟨"§ 2, stk. 2", "1", 3⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "1", 3⟩, ⟨"§ 3, stk. 2", "1", 3⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "1", 3⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 4", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "5", 4⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "4", 1⟩, ⟨"§ 11, stk. 1", "5", 1⟩, ⟨"§ 11, stk. 1", "5", 2⟩, ⟨"§ 11, stk. 1", "8", 2⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250137705
