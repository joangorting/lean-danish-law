import DkLaw.Basic

namespace DkLaw.D.A20250035329
open DkLaw

def law : Law :=
  ⟨"A20250035329", "/eli/lta/2025/353", "LBKH",
   "Bekendtgørelse af lov om afgift af ledningsført vand", "Vandafgiftsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "15 a" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)))) "22" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22 a" ⟨"repealed", 0, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)) "25" ⟨"repealed", 0, []⟩ (.node (.node .leaf "25 a" ⟨"repealed", 0, []⟩ .leaf) "26" ⟨"active", 2, []⟩ (.node .leaf "27" ⟨"active", 5, []⟩ .leaf))) "28" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "4", 1⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 7, stk. 5", "4", 2⟩, ⟨"§ 7, stk. 6", "2", 2⟩, ⟨"§ 7, stk. 7", "7", 6⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 9, stk. 2", "9", 7⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 7", "9", 2⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 13, stk. 2", "7", 2⟩, ⟨"§ 13, stk. 3", "7", 3⟩, ⟨"§ 14, stk. 1", "2", 2⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15 a", "13", 0⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 5", "7", 5⟩, ⟨"§ 20, stk. 1", "4", 1⟩, ⟨"§ 20, stk. 1", "4", 2⟩, ⟨"§ 20, stk. 1", "4", 4⟩, ⟨"§ 20, stk. 1", "9", 7⟩, ⟨"§ 20, stk. 1", "12", 1⟩, ⟨"§ 20, stk. 1", "15 a", 0⟩, ⟨"§ 20, stk. 1", "17", 2⟩, ⟨"§ 20, stk. 1", "17", 3⟩, ⟨"§ 20, stk. 1", "17", 4⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 1", "7", 5⟩, ⟨"§ 23, stk. 1", "16", 0⟩, ⟨"§ 24, stk. 1", "4", 1⟩, ⟨"§ 24, stk. 1", "7", 1⟩, ⟨"§ 24, stk. 1", "7", 2⟩, ⟨"§ 24, stk. 1", "7", 3⟩, ⟨"§ 24, stk. 1", "24", 2⟩, ⟨"§ 24, stk. 1", "24", 3⟩, ⟨"§ 24, stk. 1", "24", 4⟩, ⟨"§ 24, stk. 1", "24", 5⟩, ⟨"§ 26, stk. 2", "4", 4⟩, ⟨"§ 26, stk. 2", "27", 3⟩, ⟨"§ 27, stk. 3", "4", 1⟩, ⟨"§ 27, stk. 3", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250035329
