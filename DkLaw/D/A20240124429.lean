import DkLaw.Basic

namespace DkLaw.D.A20240124429
open DkLaw

def law : Law :=
  ⟨"A20240124429", "/eli/lta/2024/1244", "LBKH",
   "Bekendtgørelse af lov om Lønmodtagernes Garantifond", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "11 a" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "12 a" ⟨"repealed", 0, []⟩ .leaf)) "12 b" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "2 a" ⟨"active", 3, []⟩ .leaf) "2 b" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "4 a" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "5 a" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf)) "8" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "8 a" ⟨"active", 2, []⟩ .leaf) "8 b" ⟨"active", 1, []⟩ .leaf) "8 c" ⟨"active", 5, []⟩ (.node (.node .leaf "9" ⟨"active", 12, []⟩ .leaf) "9 a" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "8 a", 0⟩, ⟨"§ 1, stk. 4", "8 c", 0⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 3", "1", 1⟩, ⟨"§ 2 a, stk. 1", "1", 1⟩, ⟨"§ 2 a, stk. 1", "2", 1⟩, ⟨"§ 2 a, stk. 1", "2", 2⟩, ⟨"§ 2 a, stk. 2", "2", 1⟩, ⟨"§ 2 a, stk. 3", "2 a", 2⟩, ⟨"§ 2 b, stk. 1", "1", 2⟩, ⟨"§ 2 b, stk. 1", "2", 0⟩, ⟨"§ 2 b, stk. 2", "1", 2⟩, ⟨"§ 2 b, stk. 2", "2 a", 0⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "2 a", 2⟩, ⟨"§ 3, stk. 4", "1", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 5", "1", 2⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 4 a, stk. 2", "4 a", 1⟩, ⟨"§ 5, stk. 3", "8 a", 0⟩, ⟨"§ 5, stk. 3", "8 c", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 2", "2", 0⟩, ⟨"§ 8, stk. 2", "1", 1⟩, ⟨"§ 8 a, stk. 2", "8 a", 1⟩, ⟨"§ 8 c, stk. 2", "8 c", 1⟩, ⟨"§ 8 c, stk. 4", "8 c", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 11", "9", 4⟩, ⟨"§ 9, stk. 12", "9", 2⟩, ⟨"§ 10", "4 a", 0⟩, ⟨"§ 11 a, stk. 3", "11 a", 2⟩, ⟨"§ 13, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240124429
