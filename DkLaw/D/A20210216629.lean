import DkLaw.Basic

namespace DkLaw.D.A20210216629
open DkLaw

def law : Law :=
  ⟨"A20210216629", "/eli/lta/2021/2166", "LBKH",
   "Bekendtgørelse af lov om miljøvenligt design af energirelaterede produkter", "Ecodesignloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "10 a" ⟨"active", 3, []⟩ .leaf)) "10 b" ⟨"active", 5, []⟩ (.node (.node .leaf "11" ⟨"active", 3, []⟩ .leaf) "11 a" ⟨"active", 1, []⟩ .leaf)) "11 b" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "11 c" ⟨"active", 5, []⟩ .leaf) "12" ⟨"active", 3, []⟩ (.node .leaf "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 9, []⟩ (.node (.node .leaf "14 a" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 6, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 7, []⟩ (.node .leaf "7 a" ⟨"active", 2, []⟩ .leaf)) "8" ⟨"active", 3, []⟩ (.node (.node .leaf "8 a" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 6⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "4", 0⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 6", "7", 1⟩, ⟨"§ 7 a, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 2⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 3", "4", 1⟩, ⟨"§ 8 a, stk. 2", "8 a", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "7", 1⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "4", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "4", 0⟩, ⟨"§ 10 a, stk. 2", "10 a", 1⟩, ⟨"§ 10 b, stk. 4", "10 b", 1⟩, ⟨"§ 10 b, stk. 4", "10 b", 2⟩, ⟨"§ 10 b, stk. 5", "10 b", 1⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 3", "11 b", 0⟩, ⟨"§ 11 a", "4", 0⟩, ⟨"§ 11 c, stk. 1", "11 b", 0⟩, ⟨"§ 11 c, stk. 2", "11 c", 1⟩, ⟨"§ 11 c, stk. 3", "11 c", 2⟩, ⟨"§ 11 c, stk. 4", "11 c", 1⟩, ⟨"§ 11 c, stk. 5", "11 c", 1⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "11 c", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 3", "10 b", 0⟩, ⟨"§ 13, stk. 3", "11", 0⟩, ⟨"§ 13, stk. 3", "11 c", 0⟩, ⟨"§ 13, stk. 4", "13", 3⟩, ⟨"§ 13, stk. 5", "13", 4⟩, ⟨"§ 14 a", "11 b", 0⟩, ⟨"§ 14 a", "11 c", 0⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "7 a", 0⟩, ⟨"§ 15, stk. 1", "10", 3⟩, ⟨"§ 15, stk. 1", "10", 4⟩, ⟨"§ 15, stk. 1", "8", 1⟩, ⟨"§ 15, stk. 1", "8", 3⟩, ⟨"§ 15, stk. 1", "10 b", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "11 b", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210216629
