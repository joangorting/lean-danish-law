import DkLaw.Basic

namespace DkLaw.D.A20210006429
open DkLaw

def law : Law :=
  ⟨"A20210006429", "/eli/lta/2021/64", "LBKH",
   "Bekendtgørelse af lov om regionernes finansiering", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "14 a" ⟨"active", 4, []⟩ .leaf))) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15 a" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf)) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 5, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "23 a" ⟨"active", 1, []⟩ (.node (.node .leaf "23 b" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 7, []⟩ .leaf))) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4 a" ⟨"repealed", 0, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "11", 0⟩, ⟨"§ 3, stk. 5", "4", 0⟩, ⟨"§ 3, stk. 5", "5", 0⟩, ⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 4⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 6⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 5⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 6", "5", 5⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 3", "8", 0⟩, ⟨"§ 7, stk. 4", "3", 0⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 2", "12", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 12", "16", 0⟩, ⟨"§ 12", "9", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 14 a, stk. 1", "13", 0⟩, ⟨"§ 14 a, stk. 1", "14", 0⟩, ⟨"§ 14 a, stk. 2", "13", 0⟩, ⟨"§ 14 a, stk. 2", "14", 0⟩, ⟨"§ 14 a, stk. 4", "14 a", 2⟩, ⟨"§ 15 a", "15", 1⟩, ⟨"§ 15 a", "13", 0⟩, ⟨"§ 15 a", "14", 0⟩, ⟨"§ 16", "7", 0⟩, ⟨"§ 16", "7", 2⟩, ⟨"§ 16", "7", 3⟩, ⟨"§ 17", "4", 0⟩, ⟨"§ 17", "5", 0⟩, ⟨"§ 17", "7", 0⟩, ⟨"§ 18", "3", 0⟩, ⟨"§ 21", "3", 0⟩, ⟨"§ 22, stk. 2", "3", 0⟩, ⟨"§ 22, stk. 2", "3", 2⟩, ⟨"§ 22, stk. 2", "3", 3⟩, ⟨"§ 22, stk. 3", "6", 0⟩, ⟨"§ 22, stk. 3", "6", 2⟩, ⟨"§ 22, stk. 3", "6", 3⟩, ⟨"§ 22, stk. 4", "7", 0⟩, ⟨"§ 22, stk. 4", "7", 2⟩, ⟨"§ 22, stk. 4", "7", 3⟩, ⟨"§ 22, stk. 5", "7", 0⟩, ⟨"§ 23 b, stk. 1", "3", 0⟩, ⟨"§ 23 b, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210006429
