import DkLaw.Basic

namespace DkLaw.D.B20260048105
open DkLaw

def law : Law :=
  ⟨"B20260048105", "/eli/lta/2026/481", "BEKH",
   "Bekendtgørelse om energieffektiviseringsordning for overskudsvarme", "EFO-bekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "5", 1⟩, ⟨"§ 2, stk. 5", "7", 0⟩, ⟨"§ 4, stk. 3", "2", 1⟩, ⟨"§ 4, stk. 3", "2", 2⟩, ⟨"§ 4, stk. 3", "2", 3⟩, ⟨"§ 4, stk. 3", "2", 4⟩, ⟨"§ 4, stk. 3", "2", 5⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "5", 1⟩, ⟨"§ 4, stk. 6", "5", 1⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 4", "7", 0⟩, ⟨"§ 5, stk. 4", "8", 0⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "9", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "9", 5⟩, ⟨"§ 7, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 2", "2", 2⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "9", 5⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 1", "2", 2⟩, ⟨"§ 9, stk. 2", "2", 2⟩, ⟨"§ 9, stk. 4", "7", 0⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 5", "5", 0⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "9", 5⟩, ⟨"§ 10, stk. 1", "2", 2⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "5", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "2", 2⟩, ⟨"§ 14, stk. 1", "2", 3⟩, ⟨"§ 14, stk. 1", "2", 4⟩, ⟨"§ 14, stk. 1", "2", 5⟩, ⟨"§ 14, stk. 1", "8", 1⟩, ⟨"§ 14, stk. 1", "9", 1⟩, ⟨"§ 14, stk. 1", "9", 2⟩, ⟨"§ 14, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260048105
