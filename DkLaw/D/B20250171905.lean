import DkLaw.Basic

namespace DkLaw.D.B20250171905
open DkLaw

def law : Law :=
  ⟨"B20250171905", "/eli/lta/2025/1719", "BEKH",
   "Bekendtgørelse om betaling for generelle tilbud og for tilbud om personlig og praktisk hjælp m.v. efter §§ 79, 83, 83 b og 84 i lov om social service", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 9, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 3⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 1", "3", 4⟩, ⟨"§ 3, stk. 1", "3", 5⟩, ⟨"§ 3, stk. 1", "3", 6⟩, ⟨"§ 3, stk. 1", "3", 7⟩, ⟨"§ 3, stk. 1", "3", 8⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 3, stk. 7", "3", 2⟩, ⟨"§ 3, stk. 7", "3", 3⟩, ⟨"§ 3, stk. 7", "3", 4⟩, ⟨"§ 3, stk. 7", "3", 5⟩, ⟨"§ 3, stk. 7", "3", 6⟩, ⟨"§ 3, stk. 8", "3", 1⟩, ⟨"§ 3, stk. 8", "3", 2⟩, ⟨"§ 3, stk. 8", "3", 3⟩, ⟨"§ 3, stk. 8", "3", 4⟩, ⟨"§ 3, stk. 8", "3", 5⟩, ⟨"§ 3, stk. 8", "3", 6⟩, ⟨"§ 3, stk. 8", "3", 7⟩, ⟨"§ 3, stk. 9", "3", 1⟩, ⟨"§ 3, stk. 9", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 3⟩, ⟨"§ 4, stk. 1", "3", 4⟩, ⟨"§ 4, stk. 1", "3", 5⟩, ⟨"§ 4, stk. 1", "3", 6⟩, ⟨"§ 4, stk. 1", "3", 7⟩, ⟨"§ 4, stk. 1", "3", 8⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250171905
