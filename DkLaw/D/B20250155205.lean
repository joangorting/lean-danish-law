import DkLaw.Basic

namespace DkLaw.D.B20250155205
open DkLaw

def law : Law :=
  ⟨"B20250155205", "/eli/lta/2025/1552", "BEKH",
   "Bekendtgørelse om deling af fordele ved udnyttelse m.v. af marine genetiske ressourcer fra områder uden for staters jurisdiktion samt digital sekvensinformation om disse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 5, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 1", "4", 3⟩, ⟨"§ 16, stk. 1", "5", 2⟩, ⟨"§ 16, stk. 1", "6", 3⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 1", "13", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 5", "16", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250155205
