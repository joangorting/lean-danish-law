import DkLaw.Basic

namespace DkLaw.D.A20250109929
open DkLaw

def law : Law :=
  ⟨"A20250109929", "/eli/lta/2025/1099", "LBKH",
   "Bekendtgørelse af lov om den skattemæssige behandling af husdyrbesætninger", "Husdyrbeskatningsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 13, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "3", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 4⟩, ⟨"§ 5, stk. 1", "2", 4⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 2", "8", 3⟩, ⟨"§ 8, stk. 6", "3", 1⟩, ⟨"§ 8, stk. 8", "3", 1⟩, ⟨"§ 8, stk. 8", "8", 2⟩, ⟨"§ 8, stk. 8", "8", 3⟩, ⟨"§ 8, stk. 8", "8", 4⟩, ⟨"§ 8, stk. 8", "8", 5⟩, ⟨"§ 8, stk. 8", "8", 6⟩, ⟨"§ 8, stk. 9", "3", 1⟩, ⟨"§ 8, stk. 9", "8", 5⟩, ⟨"§ 8, stk. 10", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250109929
