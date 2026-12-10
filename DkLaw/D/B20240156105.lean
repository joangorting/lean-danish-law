import DkLaw.Basic

namespace DkLaw.D.B20240156105
open DkLaw

def law : Law :=
  ⟨"B20240156105", "/eli/lta/2024/1561", "BEKH",
   "Bekendtgørelse om apotekernes åbningstid og vagttjeneste", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 7", "1", 1⟩, ⟨"§ 1, stk. 7", "1", 2⟩, ⟨"§ 1, stk. 7", "1", 3⟩, ⟨"§ 1, stk. 7", "1", 4⟩, ⟨"§ 1, stk. 7", "1", 5⟩, ⟨"§ 1, stk. 7", "1", 6⟩, ⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 2, stk. 7", "2", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 6, stk. 1", "1", 3⟩, ⟨"§ 6, stk. 3", "1", 1⟩, ⟨"§ 6, stk. 3", "1", 2⟩, ⟨"§ 6, stk. 3", "1", 3⟩, ⟨"§ 6, stk. 3", "1", 4⟩, ⟨"§ 6, stk. 3", "1", 5⟩, ⟨"§ 6, stk. 3", "1", 6⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 1", "1", 3⟩, ⟨"§ 7, stk. 1", "1", 4⟩, ⟨"§ 7, stk. 1", "1", 5⟩, ⟨"§ 7, stk. 1", "1", 6⟩, ⟨"§ 7, stk. 1", "1", 7⟩, ⟨"§ 7, stk. 1", "1", 8⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "3", 4⟩, ⟨"§ 7, stk. 1", "3", 5⟩, ⟨"§ 7, stk. 1", "3", 6⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240156105
