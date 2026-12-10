import DkLaw.Basic

namespace DkLaw.D.A20250105429
open DkLaw

def law : Law :=
  ⟨"A20250105429", "/eli/lta/2025/1054", "LBKH",
   "Bekendtgørelse af lov om et indkomstregister", "Indkomstregisterloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "7 a" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 5", "7", 1⟩, ⟨"§ 4, stk. 6", "3", 0⟩, ⟨"§ 4, stk. 6", "2", 0⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 2⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 3⟩, ⟨"§ 7, stk. 6", "6", 0⟩, ⟨"§ 7, stk. 6", "7", 1⟩, ⟨"§ 7, stk. 6", "7", 2⟩, ⟨"§ 7, stk. 6", "7", 3⟩, ⟨"§ 7, stk. 6", "7", 4⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 7 a, stk. 5", "7 a", 1⟩, ⟨"§ 7 a, stk. 5", "7 a", 2⟩, ⟨"§ 7 a, stk. 5", "7 a", 3⟩, ⟨"§ 7 a, stk. 5", "7 a", 4⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 11, stk. 1", "2", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "4", 1⟩, ⟨"§ 11, stk. 1", "4", 2⟩, ⟨"§ 11, stk. 2", "4", 3⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 15, stk. 1", "1", 0⟩, ⟨"§ 15, stk. 1", "4", 2⟩, ⟨"§ 15, stk. 1", "4", 3⟩, ⟨"§ 15, stk. 1", "4", 4⟩, ⟨"§ 15, stk. 1", "4", 5⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "2", 0⟩, ⟨"§ 15, stk. 2", "3", 0⟩, ⟨"§ 15, stk. 2", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250105429
