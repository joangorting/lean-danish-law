import DkLaw.Basic

namespace DkLaw.D.A20240108829
open DkLaw

def law : Law :=
  ⟨"A20240108829", "/eli/lta/2024/1088", "LBKH",
   "Bekendtgørelse af lov om forbud mod salg af tobak og alkohol til personer under 18 år", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "2 a" ⟨"active", 8, []⟩ (.node .leaf "2 b" ⟨"active", 5, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"repealed", 0, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2 a, stk. 6", "2", 0⟩, ⟨"§ 2 a, stk. 6", "2 a", 2⟩, ⟨"§ 2 a, stk. 6", "2 a", 3⟩, ⟨"§ 2 a, stk. 6", "2 a", 4⟩, ⟨"§ 2 a, stk. 6", "2 a", 5⟩, ⟨"§ 2 a, stk. 7", "1", 0⟩, ⟨"§ 2 a, stk. 7", "2 a", 1⟩, ⟨"§ 2 a, stk. 8", "2 a", 6⟩, ⟨"§ 2 b, stk. 1", "1", 0⟩, ⟨"§ 2 b, stk. 1", "2 a", 0⟩, ⟨"§ 2 b, stk. 1", "2 a", 8⟩, ⟨"§ 2 b, stk. 2", "1", 0⟩, ⟨"§ 2 b, stk. 2", "2 a", 0⟩, ⟨"§ 2 b, stk. 2", "2 a", 8⟩, ⟨"§ 2 b, stk. 3", "2 b", 1⟩, ⟨"§ 2 b, stk. 4", "1", 1⟩, ⟨"§ 2 b, stk. 4", "2", 0⟩, ⟨"§ 2 b, stk. 4", "2 a", 1⟩, ⟨"§ 2 b, stk. 4", "2 a", 2⟩, ⟨"§ 2 b, stk. 4", "2 a", 4⟩, ⟨"§ 2 b, stk. 4", "2 a", 8⟩, ⟨"§ 2 b, stk. 5", "2 b", 4⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "2 a", 0⟩, ⟨"§ 5, stk. 1", "2 a", 8⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 2", "2 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240108829
