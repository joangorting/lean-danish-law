import DkLaw.Basic

namespace DkLaw.D.A20250064729
open DkLaw

def law : Law :=
  ⟨"A20250064729", "/eli/lta/2025/647", "LBKH",
   "Bekendtgørelse af lov om vejafgift", "Vejafgiftsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "10 a" ⟨"active", 1, []⟩ (.node (.node .leaf "11" ⟨"active", 3, []⟩ .leaf) "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 8, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 8, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 6", "5", 2⟩, ⟨"§ 5, stk. 2", "4", 6⟩, ⟨"§ 5, stk. 4", "3", 0⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 2", "1", 0⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 5", "3", 0⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 6", "8", 4⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 8, stk. 7", "5", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 10 a", "1", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14", "10 a", 0⟩, ⟨"§ 16, stk. 1", "7", 1⟩, ⟨"§ 16, stk. 1", "8", 1⟩, ⟨"§ 16, stk. 1", "8", 5⟩, ⟨"§ 16, stk. 2", "3", 0⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 1", "7", 1⟩, ⟨"§ 17, stk. 1", "8", 1⟩, ⟨"§ 17, stk. 1", "8", 5⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 4", "6", 4⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 18, stk. 2", "6", 4⟩, ⟨"§ 18, stk. 3", "8", 0⟩, ⟨"§ 18, stk. 4", "1", 0⟩, ⟨"§ 18, stk. 4", "5", 0⟩, ⟨"§ 18, stk. 4", "6", 1⟩, ⟨"§ 18, stk. 4", "6", 2⟩, ⟨"§ 18, stk. 4", "6", 3⟩, ⟨"§ 18, stk. 4", "6", 5⟩, ⟨"§ 18, stk. 4", "7", 0⟩, ⟨"§ 18, stk. 4", "9", 0⟩, ⟨"§ 18, stk. 4", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250064729
