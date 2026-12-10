import DkLaw.Basic

namespace DkLaw.D.A20250040129
open DkLaw

def law : Law :=
  ⟨"A20250040129", "/eli/lta/2025/401", "LBKH",
   "Bekendtgørelse af lov om afgift af visse klorerede opløsningsmidler", "Opløsningsmiddelafgiftsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"repealed", 0, []⟩ .leaf)) "13" ⟨"repealed", 0, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"repealed", 0, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 6, []⟩ .leaf) "19" ⟨"active", 7, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node .leaf "24" ⟨"repealed", 0, []⟩ .leaf)))) "25" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"repealed", 0, []⟩ .leaf) "27" ⟨"repealed", 0, []⟩ .leaf) "28" ⟨"repealed", 0, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 4, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 3", "5", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 1", "17", 2⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 10, stk. 4", "2", 3⟩, ⟨"§ 10, stk. 4", "17", 4⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "9", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 4", "16", 1⟩, ⟨"§ 17, stk. 4", "17", 1⟩, ⟨"§ 17, stk. 6", "10", 2⟩, ⟨"§ 18, stk. 1", "1", 1⟩, ⟨"§ 18, stk. 3", "17", 1⟩, ⟨"§ 18, stk. 4", "1", 2⟩, ⟨"§ 18, stk. 5", "18", 1⟩, ⟨"§ 18, stk. 6", "8", 0⟩, ⟨"§ 18, stk. 6", "9", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 7", "19", 1⟩, ⟨"§ 20, stk. 2", "19", 0⟩, ⟨"§ 22", "2", 3⟩, ⟨"§ 22", "18", 4⟩, ⟨"§ 22", "18", 5⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 4", "8", 1⟩, ⟨"§ 29", "17", 1⟩, ⟨"§ 31, stk. 1", "2", 1⟩, ⟨"§ 31, stk. 1", "10", 1⟩, ⟨"§ 31, stk. 1", "10", 2⟩, ⟨"§ 31, stk. 1", "10", 4⟩, ⟨"§ 31, stk. 1", "17", 1⟩, ⟨"§ 31, stk. 1", "19", 2⟩, ⟨"§ 31, stk. 1", "19", 3⟩, ⟨"§ 31, stk. 1", "19", 4⟩, ⟨"§ 31, stk. 1", "19", 5⟩, ⟨"§ 31, stk. 1", "22", 0⟩, ⟨"§ 31, stk. 1", "7", 0⟩, ⟨"§ 31, stk. 1", "8", 3⟩, ⟨"§ 31, stk. 1", "17", 5⟩, ⟨"§ 31, stk. 1", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250040129
