import DkLaw.Basic

namespace DkLaw.D.A20240091529
open DkLaw

def law : Law :=
  ⟨"A20240091529", "/eli/lta/2024/915", "LBKH",
   "Bekendtgørelse af lov om lønmodtageres ret til fravær fra arbejde af særlige familiemæssige årsager", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "1 a" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "3 a" ⟨"active", 1, []⟩ .leaf) "3 b" ⟨"active", 1, []⟩ .leaf)) "3 c" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "4 a" ⟨"active", 1, []⟩ .leaf) "4 b" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1 a, stk. 2", "1", 0⟩, ⟨"§ 1 a, stk. 2", "1 a", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 3", "1", 0⟩, ⟨"§ 3 a", "1", 0⟩, ⟨"§ 3 a", "1 a", 1⟩, ⟨"§ 3 b", "1 a", 1⟩, ⟨"§ 3 c", "1 a", 1⟩, ⟨"§ 4", "3 c", 0⟩, ⟨"§ 4", "1 a", 1⟩, ⟨"§ 4 a", "1 a", 1⟩, ⟨"§ 4 a", "4", 0⟩, ⟨"§ 4 b", "1 a", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 3", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240091529
