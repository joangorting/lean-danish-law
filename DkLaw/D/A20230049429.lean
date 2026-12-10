import DkLaw.Basic

namespace DkLaw.D.A20230049429
open DkLaw

def law : Law :=
  ⟨"A20230049429", "/eli/lta/2023/494", "LBKH",
   "Bekendtgørelse af lov om offentlige betalinger m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 6, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "2 a" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf))) "4" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "4 a" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 2, []⟩ .leaf) "5 a" ⟨"active", 5, []⟩ (.node (.node .leaf "5 b" ⟨"active", 1, []⟩ .leaf) "5 c" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6 a" ⟨"active", 4, []⟩ .leaf) "6 b" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 6", "1", 1⟩, ⟨"§ 1, stk. 6", "1", 2⟩, ⟨"§ 1, stk. 8", "1", 1⟩, ⟨"§ 1, stk. 8", "1", 2⟩, ⟨"§ 1, stk. 8", "1", 3⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4 a, stk. 1", "4", 1⟩, ⟨"§ 4 a, stk. 3", "4 a", 2⟩, ⟨"§ 5 a, stk. 1", "4", 0⟩, ⟨"§ 5 a, stk. 2", "12", 0⟩, ⟨"§ 5 a, stk. 5", "5 a", 1⟩, ⟨"§ 5 c, stk. 1", "4", 0⟩, ⟨"§ 5 c, stk. 1", "6 a", 0⟩, ⟨"§ 5 c, stk. 2", "5 c", 1⟩, ⟨"§ 6", "3", 2⟩, ⟨"§ 6", "7", 2⟩, ⟨"§ 6 a, stk. 1", "1", 1⟩, ⟨"§ 6 a, stk. 2", "6 a", 1⟩, ⟨"§ 6 a, stk. 3", "6 a", 1⟩, ⟨"§ 6 a, stk. 4", "6 a", 1⟩, ⟨"§ 6 b, stk. 1", "6 a", 0⟩, ⟨"§ 8, stk. 1", "12", 1⟩, ⟨"§ 8, stk. 1", "12", 3⟩, ⟨"§ 8, stk. 2", "12", 1⟩, ⟨"§ 8, stk. 2", "12", 3⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 2", "11", 0⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 2", "1", 0⟩, ⟨"§ 12, stk. 2", "5", 0⟩, ⟨"§ 12, stk. 2", "6", 0⟩, ⟨"§ 12, stk. 2", "7", 0⟩, ⟨"§ 12, stk. 3", "1", 0⟩, ⟨"§ 12, stk. 3", "5", 0⟩, ⟨"§ 12, stk. 3", "6", 0⟩, ⟨"§ 12, stk. 3", "8", 0⟩, ⟨"§ 12, stk. 5", "1", 0⟩, ⟨"§ 12, stk. 5", "5", 0⟩, ⟨"§ 12, stk. 5", "6", 0⟩, ⟨"§ 12, stk. 5", "7", 0⟩, ⟨"§ 12, stk. 5", "12", 2⟩, ⟨"§ 12, stk. 6", "1", 0⟩, ⟨"§ 12, stk. 6", "5", 0⟩, ⟨"§ 12, stk. 6", "6", 0⟩, ⟨"§ 12, stk. 6", "8", 0⟩, ⟨"§ 12, stk. 6", "12", 3⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "8", 0⟩, ⟨"§ 13, stk. 2", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230049429
