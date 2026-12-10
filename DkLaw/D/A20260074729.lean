import DkLaw.Basic

namespace DkLaw.D.A20260074729
open DkLaw

def law : Law :=
  ⟨"A20260074729", "/eli/lta/2026/747", "LBKH",
   "Bekendtgørelse af lov om elevers og studerendes undervisningsmiljø", "Undervisningsmiljøloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ (.node .leaf "1 b" ⟨"active", 2, []⟩ .leaf)) "1 c" ⟨"active", 5, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf))) "7" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "7 a" ⟨"active", 3, []⟩ .leaf) "7 b" ⟨"active", 1, []⟩ (.node .leaf "7 c" ⟨"active", 3, []⟩ .leaf)) "7 d" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1 c, stk. 2", "1 c", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 7 a, stk. 1", "1 b", 0⟩, ⟨"§ 7 a, stk. 1", "1 c", 0⟩, ⟨"§ 7 a, stk. 2", "7 a", 1⟩, ⟨"§ 7 b", "7 a", 2⟩, ⟨"§ 7 c, stk. 1", "1 b", 0⟩, ⟨"§ 7 c, stk. 1", "1 c", 0⟩, ⟨"§ 7 c, stk. 2", "7 c", 1⟩, ⟨"§ 7 c, stk. 3", "7 c", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20260074729
