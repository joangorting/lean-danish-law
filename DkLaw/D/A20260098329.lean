import DkLaw.Basic

namespace DkLaw.D.A20260098329
open DkLaw

def law : Law :=
  ⟨"A20260098329", "/eli/lta/2026/983", "LBKH",
   "Bekendtgørelse af lov om særligt tilrettelagt ungdomsuddannelse (stu-loven)", "STU-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "1 a" ⟨"active", 2, []⟩ (.node .leaf "10" ⟨"active", 2, []⟩ .leaf)) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "12 a" ⟨"active", 2, []⟩ (.node .leaf "13" ⟨"active", 3, []⟩ .leaf))) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf)) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "2 a" ⟨"active", 3, []⟩ .leaf))) "2 b" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "3 a" ⟨"active", 2, []⟩ (.node .leaf "3 b" ⟨"active", 2, []⟩ .leaf)) "3 c" ⟨"active", 4, []⟩ (.node (.node .leaf "3 d" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "4 a" ⟨"active", 4, []⟩ .leaf))) "5" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "5 a" ⟨"active", 4, []⟩ .leaf) "5 b" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "8", 4⟩, ⟨"§ 2, stk. 2", "2 a", 0⟩, ⟨"§ 2 a, stk. 2", "2 a", 1⟩, ⟨"§ 2 a, stk. 3", "2 a", 1⟩, ⟨"§ 2 b, stk. 1", "3 b", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3 a, stk. 1", "9", 0⟩, ⟨"§ 3 c, stk. 1", "3 b", 1⟩, ⟨"§ 3 c, stk. 1", "3 c", 2⟩, ⟨"§ 3 c, stk. 1", "3 c", 3⟩, ⟨"§ 3 c, stk. 2", "5", 3⟩, ⟨"§ 3 d", "3 b", 1⟩, ⟨"§ 3 d", "5", 2⟩, ⟨"§ 4 a, stk. 2", "6", 0⟩, ⟨"§ 4 a, stk. 2", "9", 0⟩, ⟨"§ 4 a, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 2", "5", 3⟩, ⟨"§ 5, stk. 5", "4", 2⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 6", "4", 2⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 5, stk. 7", "5", 1⟩, ⟨"§ 5 a, stk. 2", "3", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 9, stk. 4", "8", 4⟩, ⟨"§ 9, stk. 4", "8", 1⟩, ⟨"§ 12, stk. 2", "3", 0⟩, ⟨"§ 12, stk. 2", "7", 2⟩, ⟨"§ 12, stk. 2", "8", 1⟩, ⟨"§ 12, stk. 2", "8", 3⟩, ⟨"§ 12, stk. 2", "8", 4⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260098329
