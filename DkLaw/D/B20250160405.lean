import DkLaw.Basic

namespace DkLaw.D.B20250160405
open DkLaw

def law : Law :=
  ⟨"B20250160405", "/eli/lta/2025/1604", "BEKH",
   "Bekendtgørelse om mærkning m.m. af cannabismellemprodukter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 3", "9", 0⟩, ⟨"§ 7, stk. 4", "9", 0⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 4", "6", 0⟩, ⟨"§ 9, stk. 1", "7", 4⟩, ⟨"§ 9, stk. 5", "6", 0⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 1", "8", 1⟩, ⟨"§ 12, stk. 1", "8", 2⟩, ⟨"§ 12, stk. 1", "8", 4⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 1", "9", 2⟩, ⟨"§ 12, stk. 1", "9", 3⟩, ⟨"§ 12, stk. 1", "9", 5⟩, ⟨"§ 12, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250160405
