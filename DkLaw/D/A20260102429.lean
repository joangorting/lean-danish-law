import DkLaw.Basic

namespace DkLaw.D.A20260102429
open DkLaw

def law : Law :=
  ⟨"A20260102429", "/eli/lta/2026/1024", "LBKH",
   "Bekendtgørelse af lov om pas til danske statsborgere m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "1 b" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 6, []⟩ .leaf)) "2 a" ⟨"active", 3, []⟩ (.node (.node .leaf "2 b" ⟨"active", 4, []⟩ .leaf) "2 c" ⟨"active", 2, []⟩ (.node .leaf "2 d" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "4 a" ⟨"active", 6, []⟩ .leaf) "4 b" ⟨"active", 2, []⟩ (.node .leaf "4 c" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"repealed", 0, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1 b, stk. 3", "1 b", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 1⟩, ⟨"§ 2 a, stk. 2", "2 a", 1⟩, ⟨"§ 2 a, stk. 3", "2 a", 2⟩, ⟨"§ 2 b, stk. 1", "2", 1⟩, ⟨"§ 2 b, stk. 1", "2", 3⟩, ⟨"§ 2 b, stk. 2", "2 b", 1⟩, ⟨"§ 2 b, stk. 3", "2 b", 1⟩, ⟨"§ 2 b, stk. 4", "2 b", 3⟩, ⟨"§ 2 d, stk. 1", "2", 1⟩, ⟨"§ 2 d, stk. 1", "2", 2⟩, ⟨"§ 2 d, stk. 2", "2", 1⟩, ⟨"§ 2 d, stk. 2", "2 d", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4 a, stk. 1", "4 b", 0⟩, ⟨"§ 4 a, stk. 1", "4 a", 2⟩, ⟨"§ 4 a, stk. 1", "4 a", 3⟩, ⟨"§ 4 a, stk. 1", "4 a", 4⟩, ⟨"§ 4 a, stk. 1", "4 a", 5⟩, ⟨"§ 4 a, stk. 1", "4 a", 6⟩, ⟨"§ 4 a, stk. 6", "2", 4⟩, ⟨"§ 4 a, stk. 6", "2", 1⟩, ⟨"§ 4 c, stk. 1", "4 a", 2⟩, ⟨"§ 4 c, stk. 1", "4 a", 3⟩, ⟨"§ 4 c, stk. 1", "4 a", 4⟩, ⟨"§ 4 c, stk. 1", "4 a", 5⟩, ⟨"§ 4 c, stk. 1", "4 a", 6⟩, ⟨"§ 4 c, stk. 1", "4 b", 1⟩, ⟨"§ 4 c, stk. 2", "4 a", 2⟩, ⟨"§ 4 c, stk. 2", "4 b", 1⟩, ⟨"§ 4 c, stk. 2", "4 c", 1⟩, ⟨"§ 5, stk. 1", "2 b", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260102429
