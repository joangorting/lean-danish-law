import DkLaw.Basic

namespace DkLaw.D.B20250061805
open DkLaw

def law : Law :=
  ⟨"B20250061805", "/eli/lta/2025/618", "BEKH",
   "Bekendtgørelse om medicintilskud", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 8, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "2", 1⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 2", "1", 3⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 2", "2", 3⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 5", "1", 2⟩, ⟨"§ 5", "1", 3⟩, ⟨"§ 5", "2", 2⟩, ⟨"§ 5", "2", 3⟩, ⟨"§ 5", "14", 0⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 9", "7", 2⟩, ⟨"§ 9", "7", 3⟩, ⟨"§ 9", "13", 2⟩, ⟨"§ 9", "13", 3⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 2", "10", 1⟩, ⟨"§ 13, stk. 1", "1", 1⟩, ⟨"§ 13, stk. 1", "2", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 4", "1", 2⟩, ⟨"§ 14, stk. 6", "14", 7⟩, ⟨"§ 17", "9", 0⟩, ⟨"§ 18", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250061805
