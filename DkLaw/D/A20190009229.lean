import DkLaw.Basic

namespace DkLaw.D.A20190009229
open DkLaw

def law : Law :=
  ⟨"A20190009229", "/eli/lta/2019/92", "LBKH",
   "Bekendtgørelse af lov om beskyttelse af halvlederprodukters udformning (topografi)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "12 a" ⟨"active", 5, []⟩ .leaf) "12 b" ⟨"active", 2, []⟩ .leaf)) "12 c" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 5, []⟩ (.node (.node .leaf "15 a" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf))) "17" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 2", "2", 2⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 10", "2", 2⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 10", "5", 1⟩, ⟨"§ 10", "5", 4⟩, ⟨"§ 11, stk. 4", "6", 1⟩, ⟨"§ 12 a, stk. 1", "8", 0⟩, ⟨"§ 12 a, stk. 2", "11", 0⟩, ⟨"§ 12 b, stk. 1", "12 a", 0⟩, ⟨"§ 12 b, stk. 2", "12 a", 0⟩, ⟨"§ 13, stk. 1", "6", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 2⟩, ⟨"§ 15 a, stk. 1", "14", 0⟩, ⟨"§ 15 a, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 1", "6", 1⟩, ⟨"§ 18", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190009229
