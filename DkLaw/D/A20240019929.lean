import DkLaw.Basic

namespace DkLaw.D.A20240019929
open DkLaw

def law : Law :=
  ⟨"A20240019929", "/eli/lta/2024/199", "LBKH",
   "Bekendtgørelse af lov om kontinentalsoklen og visse aktiviteter på søterritoriet", "Kontinentalsokkelloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "2 a" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "3 a" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "4 a" ⟨"active", 1, []⟩ .leaf) "4 b" ⟨"active", 1, []⟩ (.node (.node .leaf "4 c" ⟨"active", 2, []⟩ .leaf) "4 d" ⟨"active", 1, []⟩ .leaf))) "4 e" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4 f" ⟨"active", 1, []⟩ .leaf) "4 g" ⟨"active", 2, []⟩ .leaf) "4 h" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf)) "6 a" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "6 b" ⟨"active", 2, []⟩ .leaf) "6 c" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 2", "1", 2⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2 a, stk. 2", "2 a", 1⟩, ⟨"§ 2 a, stk. 3", "2 a", 1⟩, ⟨"§ 2 a, stk. 4", "2 a", 1⟩, ⟨"§ 3 a, stk. 2", "3 a", 1⟩, ⟨"§ 3 a, stk. 3", "4", 2⟩, ⟨"§ 3 a, stk. 3", "4 a", 0⟩, ⟨"§ 3 a, stk. 4", "3 a", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4 a", "2", 1⟩, ⟨"§ 4 a", "2 a", 1⟩, ⟨"§ 4 a", "3 a", 1⟩, ⟨"§ 4 a", "4", 1⟩, ⟨"§ 4 c, stk. 1", "3 a", 1⟩, ⟨"§ 4 c, stk. 1", "4", 1⟩, ⟨"§ 4 c, stk. 1", "3 a", 0⟩, ⟨"§ 4 c, stk. 1", "4 a", 0⟩, ⟨"§ 4 c, stk. 2", "3 a", 1⟩, ⟨"§ 4 d", "2 a", 0⟩, ⟨"§ 4 d", "3 a", 0⟩, ⟨"§ 4 d", "4 c", 0⟩, ⟨"§ 4 e", "2", 1⟩, ⟨"§ 4 e", "2 a", 0⟩, ⟨"§ 4 e", "3 a", 1⟩, ⟨"§ 4 e", "4", 1⟩, ⟨"§ 4 f", "3 a", 1⟩, ⟨"§ 4 f", "4", 1⟩, ⟨"§ 4 h, stk. 2", "4 h", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "4 b", 0⟩, ⟨"§ 5, stk. 2", "4 c", 2⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "2 a", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "4 g", 0⟩, ⟨"§ 6, stk. 2", "1 a", 0⟩, ⟨"§ 6 a, stk. 2", "2", 1⟩, ⟨"§ 6 a, stk. 2", "2 a", 1⟩, ⟨"§ 6 a, stk. 2", "3 a", 1⟩, ⟨"§ 6 a, stk. 2", "4", 1⟩, ⟨"§ 6 a, stk. 2", "4 b", 0⟩, ⟨"§ 6 a, stk. 2", "4 a", 0⟩, ⟨"§ 6 a, stk. 3", "6 a", 2⟩, ⟨"§ 6 a, stk. 6", "3 a", 2⟩, ⟨"§ 6 a, stk. 6", "3 a", 1⟩, ⟨"§ 6 b, stk. 1", "6 a", 0⟩, ⟨"§ 6 b, stk. 2", "6 a", 0⟩, ⟨"§ 6 c, stk. 1", "3 a", 1⟩, ⟨"§ 6 c, stk. 1", "3 a", 2⟩, ⟨"§ 6 c, stk. 2", "6 c", 1⟩, ⟨"§ 7, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240019929
