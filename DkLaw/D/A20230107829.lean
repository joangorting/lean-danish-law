import DkLaw.Basic

namespace DkLaw.D.A20230107829
open DkLaw

def law : Law :=
  ⟨"A20230107829", "/eli/lta/2023/1078", "LBKH",
   "Bekendtgørelse af lov om international fuldbyrdelse af forældremyndighedsafgørelser m.v. (internationale børnebortførelser)", "Børnebortførelsesloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "18 a" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "20 a" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "20 b" ⟨"active", 4, []⟩ .leaf) "20 c" ⟨"active", 1, []⟩ (.node .leaf "20 d" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "9", 0⟩, ⟨"§ 2, stk. 1", "12", 0⟩, ⟨"§ 2, stk. 1", "13", 0⟩, ⟨"§ 2, stk. 1", "15", 1⟩, ⟨"§ 2, stk. 1", "16", 0⟩, ⟨"§ 2, stk. 1", "18", 0⟩, ⟨"§ 2, stk. 1", "20", 0⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 2", "10", 0⟩, ⟨"§ 2, stk. 2", "12", 0⟩, ⟨"§ 2, stk. 2", "14", 0⟩, ⟨"§ 2, stk. 2", "20", 0⟩, ⟨"§ 2, stk. 3", "20 a", 0⟩, ⟨"§ 2, stk. 3", "20 d", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "8", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "10", 1⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 2", "5", 0⟩, ⟨"§ 14, stk. 1", "10", 1⟩, ⟨"§ 14, stk. 3", "10", 1⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "10", 1⟩, ⟨"§ 15, stk. 2", "10", 1⟩, ⟨"§ 16", "4", 0⟩, ⟨"§ 16", "10", 1⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 1", "10", 1⟩, ⟨"§ 18 a", "18", 2⟩, ⟨"§ 19, stk. 1", "10", 1⟩, ⟨"§ 19, stk. 2", "10", 2⟩, ⟨"§ 19, stk. 2", "10", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20 a, stk. 4", "20 a", 1⟩, ⟨"§ 20 a, stk. 4", "20 a", 2⟩, ⟨"§ 20 a, stk. 4", "20 a", 3⟩, ⟨"§ 20 b, stk. 1", "20 a", 4⟩, ⟨"§ 21, stk. 2", "10", 0⟩, ⟨"§ 24, stk. 3", "1", 0⟩, ⟨"§ 24, stk. 3", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230107829
