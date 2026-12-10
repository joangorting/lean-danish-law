import DkLaw.Basic

namespace DkLaw.D.A20240006029
open DkLaw

def law : Law :=
  ⟨"A20240006029", "/eli/lta/2024/60", "LBKH",
   "Bekendtgørelse af lov om foderstoffer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "1 a" ⟨"active", 3, []⟩ .leaf) "1 b" ⟨"active", 1, []⟩ (.node .leaf "1 c" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "2 a" ⟨"active", 1, []⟩ .leaf) "2 b" ⟨"active", 3, []⟩ .leaf) "2 c" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "3 a" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "4 a" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "5 a" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 1, stk. 8", "1", 1⟩, ⟨"§ 1, stk. 8", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 4", "1", 0⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2 c, stk. 2", "2 c", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 1", "2", 2⟩, ⟨"§ 6, stk. 1", "2", 3⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 1", "2", 4⟩, ⟨"§ 6, stk. 1", "2 a", 0⟩, ⟨"§ 6, stk. 1", "2 b", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240006029
