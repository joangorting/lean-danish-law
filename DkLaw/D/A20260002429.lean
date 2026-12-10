import DkLaw.Basic

namespace DkLaw.D.A20260002429
open DkLaw

def law : Law :=
  ⟨"A20260002429", "/eli/lta/2026/24", "LBKH",
   "Bekendtgørelse af lov om skattefri virksomhedsomdannelse", "Virksomhedsomdannelsesloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"repealed", 0, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node (.node .leaf "8 a" ⟨"repealed", 0, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "4", 2⟩, ⟨"§ 2, stk. 1", "4", 3⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 3", "4", 2⟩, ⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 3", "1", 2⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "2", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 5", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260002429
