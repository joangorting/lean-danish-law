import DkLaw.Basic

namespace DkLaw.D.A20250031829
open DkLaw

def law : Law :=
  ⟨"A20250031829", "/eli/lta/2025/318", "LBKH",
   "Bekendtgørelse af lov om musik", "Musikloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "12 a" ⟨"active", 5, []⟩ .leaf) "12 b" ⟨"repealed", 0, []⟩ (.node (.node .leaf "12 c" ⟨"repealed", 0, []⟩ .leaf) "12 d" ⟨"repealed", 0, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"repealed", 0, []⟩ .leaf) "2" ⟨"repealed", 0, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "3 a" ⟨"active", 4, []⟩ .leaf))) "3 b" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "3 c" ⟨"active", 8, []⟩ .leaf) "3 d" ⟨"active", 4, []⟩ .leaf) "3 e" ⟨"active", 3, []⟩ (.node (.node .leaf "3 f" ⟨"repealed", 0, []⟩ .leaf) "3 g" ⟨"active", 2, []⟩ .leaf)) "3 h" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3 i" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3 c, stk. 4", "3 c", 1⟩, ⟨"§ 3 g, stk. 2", "3 g", 1⟩, ⟨"§ 3 h", "3 g", 0⟩, ⟨"§ 3 i, stk. 1", "3 g", 0⟩, ⟨"§ 3 i, stk. 2", "3 i", 1⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 12 a, stk. 5", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250031829
