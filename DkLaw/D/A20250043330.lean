import DkLaw.Basic

namespace DkLaw.D.A20250043330
open DkLaw

def law : Law :=
  ⟨"A20250043330", "/eli/lta/2025/433", "LOVH",
   "Lov om kritiske enheders modstandsdygtighed (CER-loven)", "CER-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 3, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 7, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "4", 0⟩, ⟨"§ 1, stk. 4", "9", 0⟩, ⟨"§ 1, stk. 4", "14", 0⟩, ⟨"§ 1, stk. 4", "16", 0⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 1, stk. 6", "4", 0⟩, ⟨"§ 1, stk. 6", "9", 0⟩, ⟨"§ 1, stk. 6", "14", 0⟩, ⟨"§ 1, stk. 6", "16", 0⟩, ⟨"§ 2", "3", 0⟩, ⟨"§ 3, stk. 2", "3", 3⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 5", "6", 0⟩, ⟨"§ 3, stk. 5", "9", 0⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 3", "16", 0⟩, ⟨"§ 5, stk. 3", "3", 5⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 7", "8", 2⟩, ⟨"§ 8, stk. 7", "8", 3⟩, ⟨"§ 13, stk. 2", "8", 0⟩, ⟨"§ 13, stk. 2", "10", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 16", "4", 0⟩, ⟨"§ 17, stk. 1", "4", 2⟩, ⟨"§ 17, stk. 1", "5", 1⟩, ⟨"§ 17, stk. 1", "5", 2⟩, ⟨"§ 17, stk. 1", "5", 3⟩, ⟨"§ 17, stk. 1", "6", 1⟩, ⟨"§ 17, stk. 1", "6", 2⟩, ⟨"§ 17, stk. 1", "7", 0⟩, ⟨"§ 17, stk. 1", "8", 1⟩, ⟨"§ 17, stk. 1", "8", 3⟩, ⟨"§ 17, stk. 1", "8", 4⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 1", "3", 4⟩, ⟨"§ 17, stk. 1", "14", 1⟩, ⟨"§ 17, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250043330
