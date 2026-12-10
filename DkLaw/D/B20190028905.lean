import DkLaw.Basic

namespace DkLaw.D.B20190028905
open DkLaw

def law : Law :=
  ⟨"B20190028905", "/eli/lta/2019/289", "BEKH",
   "Bekendtgørelse om indgåelse af ægteskab", "Ægteskabsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "22", 1⟩, ⟨"§ 1, stk. 1", "22", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 5, stk. 1", "22", 1⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 19", "21", 2⟩, ⟨"§ 21, stk. 1", "22", 1⟩, ⟨"§ 21, stk. 2", "19", 0⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 1", "22", 1⟩, ⟨"§ 23, stk. 2", "22", 1⟩, ⟨"§ 25, stk. 1", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190028905
