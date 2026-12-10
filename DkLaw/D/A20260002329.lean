import DkLaw.Basic

namespace DkLaw.D.A20260002329
open DkLaw

def law : Law :=
  ⟨"A20260002329", "/eli/lta/2026/23", "LBKH",
   "Bekendtgørelse af lov om fyrværkeri og andre pyrotekniske artikler", "Fyrværkeriloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "2 a" ⟨"active", 5, []⟩ .leaf)) "2 b" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "2 c" ⟨"active", 2, []⟩ .leaf) "2 d" ⟨"active", 1, []⟩ .leaf) "2 e" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))) "3 a" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "3 b" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "6 a" ⟨"repealed", 0, []⟩ .leaf)) "6 b" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6 c" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"repealed", 0, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 2 a, stk. 1", "1", 2⟩, ⟨"§ 2 a, stk. 1", "2", 1⟩, ⟨"§ 2 a, stk. 1", "3", 1⟩, ⟨"§ 2 a, stk. 3", "1", 2⟩, ⟨"§ 2 a, stk. 3", "2", 1⟩, ⟨"§ 2 a, stk. 4", "1", 2⟩, ⟨"§ 2 a, stk. 4", "2", 1⟩, ⟨"§ 2 a, stk. 5", "1", 2⟩, ⟨"§ 2 a, stk. 5", "2", 1⟩, ⟨"§ 2 a, stk. 5", "3", 1⟩, ⟨"§ 2 d", "1", 1⟩, ⟨"§ 2 d", "2 b", 2⟩, ⟨"§ 2 d", "2 b", 3⟩, ⟨"§ 2 d", "2 c", 0⟩, ⟨"§ 2 e, stk. 2", "2 e", 1⟩, ⟨"§ 3", "2 a", 5⟩, ⟨"§ 3 a, stk. 3", "3 a", 2⟩, ⟨"§ 3 b, stk. 2", "3 b", 1⟩, ⟨"§ 4, stk. 2", "2", 5⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6 b, stk. 2", "6 b", 1⟩, ⟨"§ 6 b, stk. 3", "6 b", 1⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 7, stk. 1", "2", 3⟩, ⟨"§ 7, stk. 1", "2", 4⟩, ⟨"§ 7, stk. 1", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260002329
