import DkLaw.Basic

namespace DkLaw.D.A20260044129
open DkLaw

def law : Law :=
  ⟨"A20260044129", "/eli/lta/2026/441", "LBKH",
   "Bekendtgørelse af lov om ungdomsskoler", "Ungdomsskoleloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf)) "29" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "29 a" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf) "3 a" ⟨"active", 3, []⟩ (.node (.node .leaf "3 b" ⟨"active", 1, []⟩ .leaf) "3 c" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "4 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 3 a, stk. 2", "3 a", 1⟩, ⟨"§ 3 a, stk. 3", "3 a", 1⟩, ⟨"§ 4", "11", 0⟩, ⟨"§ 4", "7", 0⟩, ⟨"§ 5, stk. 1", "3", 4⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 5, stk. 2", "8", 0⟩, ⟨"§ 6", "8", 2⟩, ⟨"§ 7, stk. 1", "4 a", 0⟩, ⟨"§ 7, stk. 2", "8", 4⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "4 a", 0⟩, ⟨"§ 28, stk. 1", "10", 2⟩, ⟨"§ 28, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260044129
