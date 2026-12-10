import DkLaw.Basic

namespace DkLaw.D.B20260003105
open DkLaw

def law : Law :=
  ⟨"B20260003105", "/eli/lta/2026/31", "BEKH",
   "Bekendtgørelse om betaling for generelle tilbud, dele af helhedspleje, madlevering og madordning", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 9, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 4, stk. 1", "4", 5⟩, ⟨"§ 4, stk. 1", "4", 6⟩, ⟨"§ 4, stk. 1", "4", 7⟩, ⟨"§ 4, stk. 1", "4", 8⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 4, stk. 7", "4", 2⟩, ⟨"§ 4, stk. 7", "4", 3⟩, ⟨"§ 4, stk. 7", "4", 4⟩, ⟨"§ 4, stk. 7", "4", 5⟩, ⟨"§ 4, stk. 7", "4", 6⟩, ⟨"§ 4, stk. 8", "4", 1⟩, ⟨"§ 4, stk. 8", "4", 2⟩, ⟨"§ 4, stk. 8", "4", 3⟩, ⟨"§ 4, stk. 8", "4", 4⟩, ⟨"§ 4, stk. 8", "4", 5⟩, ⟨"§ 4, stk. 8", "4", 6⟩, ⟨"§ 4, stk. 8", "4", 7⟩, ⟨"§ 4, stk. 9", "4", 1⟩, ⟨"§ 4, stk. 9", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 3⟩, ⟨"§ 5, stk. 1", "4", 4⟩, ⟨"§ 5, stk. 1", "4", 5⟩, ⟨"§ 5, stk. 1", "4", 6⟩, ⟨"§ 5, stk. 1", "4", 7⟩, ⟨"§ 5, stk. 1", "4", 8⟩, ⟨"§ 5, stk. 2", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260003105
