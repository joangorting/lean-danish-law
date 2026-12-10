import DkLaw.Basic

namespace DkLaw.D.A20250116429
open DkLaw

def law : Law :=
  ⟨"A20250116429", "/eli/lta/2025/1164", "LBKH",
   "Bekendtgørelse af lov om vægtafgift af motorkøretøjer m.v.", "Vægtafgiftsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"repealed", 0, []⟩ .leaf) "15" ⟨"active", 5, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "18" ⟨"repealed", 0, []⟩ .leaf) "19" ⟨"repealed", 0, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf)) "2 a" ⟨"active", 4, []⟩ (.node (.node .leaf "2 b" ⟨"active", 3, []⟩ .leaf) "2 c" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"repealed", 0, []⟩ .leaf)))) "20 a" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 6, []⟩ .leaf) "22" ⟨"repealed", 0, []⟩ (.node .leaf "23" ⟨"active", 5, []⟩ .leaf)) "23 a" ⟨"active", 4, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 13, []⟩ .leaf) "4 a" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "3", 1⟩, ⟨"§ 2, stk. 2", "4", 1⟩, ⟨"§ 2, stk. 2", "15", 0⟩, ⟨"§ 2, stk. 3", "3", 1⟩, ⟨"§ 2, stk. 3", "4", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2 a, stk. 1", "4", 1⟩, ⟨"§ 2 b, stk. 2", "2 b", 1⟩, ⟨"§ 3, stk. 1", "15", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 4, stk. 1", "4", 6⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 6", "8", 2⟩, ⟨"§ 4, stk. 8", "4", 1⟩, ⟨"§ 4, stk. 9", "4", 8⟩, ⟨"§ 4, stk. 10", "4", 1⟩, ⟨"§ 4, stk. 11", "4", 1⟩, ⟨"§ 4, stk. 12", "4", 1⟩, ⟨"§ 4, stk. 13", "4", 7⟩, ⟨"§ 4 a, stk. 1", "2 c", 0⟩, ⟨"§ 4 a, stk. 2", "4", 0⟩, ⟨"§ 4 a, stk. 2", "4 a", 1⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 9, stk. 1", "3", 1⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 12, stk. 2", "6", 3⟩, ⟨"§ 15, stk. 3", "2 b", 1⟩, ⟨"§ 15, stk. 3", "3", 1⟩, ⟨"§ 15, stk. 3", "4", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 21, stk. 1", "4", 1⟩, ⟨"§ 21, stk. 3", "4", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "4", 1⟩, ⟨"§ 21, stk. 4", "2", 3⟩, ⟨"§ 21, stk. 4", "21", 5⟩, ⟨"§ 21, stk. 5", "21", 1⟩, ⟨"§ 21, stk. 5", "21", 3⟩, ⟨"§ 23, stk. 2", "4", 11⟩, ⟨"§ 23, stk. 2", "4", 12⟩, ⟨"§ 23, stk. 2", "4", 13⟩, ⟨"§ 23, stk. 2", "9", 2⟩, ⟨"§ 23, stk. 2", "4", 8⟩, ⟨"§ 23 a, stk. 2", "23 a", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250116429
