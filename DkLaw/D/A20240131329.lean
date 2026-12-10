import DkLaw.Basic

namespace DkLaw.D.A20240131329
open DkLaw

def law : Law :=
  ⟨"A20240131329", "/eli/lta/2024/1313", "LBKH",
   "Bekendtgørelse af lov om DSB", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"repealed", 0, []⟩ .leaf)) "15 a" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "15 b" ⟨"repealed", 0, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf)) "18" ⟨"repealed", 0, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf))) "2 a" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"repealed", 0, []⟩ (.node .leaf "22" ⟨"repealed", 0, []⟩ .leaf)) "23" ⟨"active", 3, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"repealed", 0, []⟩ .leaf)) "26" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "26 a" ⟨"repealed", 0, []⟩ .leaf) "26 b" ⟨"repealed", 0, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 2 a, stk. 3", "2 a", 1⟩, ⟨"§ 4, stk. 1", "5", 2⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 14, stk. 5", "14", 4⟩, ⟨"§ 24", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20240131329
