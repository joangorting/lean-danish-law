import DkLaw.Basic

namespace DkLaw.D.B20250169405
open DkLaw

def law : Law :=
  ⟨"B20250169405", "/eli/lta/2025/1694", "BEKH",
   "Bekendtgørelse om en skattefri seniorpræmie", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 6, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8", "1", 2⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 3", "11", 1⟩, ⟨"§ 13, stk. 4", "11", 2⟩, ⟨"§ 13, stk. 6", "1", 3⟩, ⟨"§ 14, stk. 1", "13", 2⟩, ⟨"§ 14, stk. 1", "13", 3⟩, ⟨"§ 14, stk. 1", "13", 4⟩, ⟨"§ 14, stk. 1", "13", 5⟩, ⟨"§ 14, stk. 1", "13", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250169405
