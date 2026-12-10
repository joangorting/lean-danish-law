import DkLaw.Basic

namespace DkLaw.D.A20210068629
open DkLaw

def law : Law :=
  ⟨"A20210068629", "/eli/lta/2021/686", "LBKH",
   "Bekendtgørelse af lov om Digital Post fra offentlige afsendere", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "10 a" ⟨"active", 2, []⟩ (.node .leaf "10 b" ⟨"active", 4, []⟩ .leaf)) "10 c" ⟨"active", 1, []⟩ (.node (.node .leaf "11" ⟨"active", 2, []⟩ .leaf) "12" ⟨"active", 5, []⟩ (.node .leaf "13" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2 a" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 8, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "7", 0⟩, ⟨"§ 1", "3", 0⟩, ⟨"§ 1", "4", 0⟩, ⟨"§ 1", "10", 0⟩, ⟨"§ 2 a, stk. 1", "2", 0⟩, ⟨"§ 2 a, stk. 1", "3", 0⟩, ⟨"§ 2 a, stk. 1", "4", 0⟩, ⟨"§ 2 a, stk. 5", "2 a", 3⟩, ⟨"§ 2 a, stk. 5", "2 a", 4⟩, ⟨"§ 3, stk. 1", "5", 1⟩, ⟨"§ 3, stk. 1", "5", 3⟩, ⟨"§ 3, stk. 2", "5", 4⟩, ⟨"§ 3, stk. 3", "5", 1⟩, ⟨"§ 3, stk. 3", "5", 3⟩, ⟨"§ 3, stk. 3", "5", 4⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "5", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 2", "10", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 4⟩, ⟨"§ 5, stk. 1", "5", 3⟩, ⟨"§ 5, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 4", "3", 2⟩, ⟨"§ 5, stk. 7", "5", 1⟩, ⟨"§ 5, stk. 7", "5", 3⟩, ⟨"§ 5, stk. 7", "5", 4⟩, ⟨"§ 5, stk. 8", "5", 3⟩, ⟨"§ 5, stk. 8", "5", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "9", 0⟩, ⟨"§ 7, stk. 1", "11", 1⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "10", 0⟩, ⟨"§ 7, stk. 1", "7", 5⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 8", "11", 1⟩, ⟨"§ 8", "7", 5⟩, ⟨"§ 8", "10", 0⟩, ⟨"§ 9", "7", 1⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10 a, stk. 1", "2", 1⟩, ⟨"§ 10 a, stk. 2", "10 a", 1⟩, ⟨"§ 10 b, stk. 1", "2", 1⟩, ⟨"§ 10 b, stk. 4", "10 b", 3⟩, ⟨"§ 12, stk. 2", "3", 1⟩, ⟨"§ 12, stk. 3", "3", 2⟩, ⟨"§ 12, stk. 4", "3", 3⟩, ⟨"§ 12, stk. 4", "3", 1⟩, ⟨"§ 12, stk. 5", "3", 3⟩, ⟨"§ 12, stk. 5", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210068629
