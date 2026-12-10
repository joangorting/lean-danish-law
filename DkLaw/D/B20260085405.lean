import DkLaw.Basic

namespace DkLaw.D.B20260085405
open DkLaw

def law : Law :=
  ⟨"B20260085405", "/eli/lta/2026/854", "BEKH",
   "Bekendtgørelse om støj fra maskiner til brug i det fri", "Maskinstøjsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 9, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 1⟩, ⟨"§ 1, stk. 4", "8", 0⟩, ⟨"§ 1, stk. 4", "10", 0⟩, ⟨"§ 1, stk. 5", "8", 0⟩, ⟨"§ 1, stk. 5", "10", 0⟩, ⟨"§ 1, stk. 5", "2", 0⟩, ⟨"§ 1, stk. 6", "8", 0⟩, ⟨"§ 1, stk. 6", "10", 0⟩, ⟨"§ 1, stk. 6", "2", 0⟩, ⟨"§ 1, stk. 7", "9", 3⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "9", 0⟩, ⟨"§ 3, stk. 1", "7", 5⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 7, stk. 3", "6", 0⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "3", 1⟩, ⟨"§ 9, stk. 3", "5", 0⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 9, stk. 6", "9", 4⟩, ⟨"§ 9, stk. 8", "9", 1⟩, ⟨"§ 9, stk. 8", "9", 4⟩, ⟨"§ 9, stk. 9", "6", 0⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12", "3", 0⟩, ⟨"§ 12", "4", 0⟩, ⟨"§ 12", "3", 1⟩, ⟨"§ 20, stk. 1", "3", 0⟩, ⟨"§ 20, stk. 1", "5", 0⟩, ⟨"§ 20, stk. 1", "7", 2⟩, ⟨"§ 20, stk. 1", "7", 3⟩, ⟨"§ 20, stk. 1", "7", 4⟩, ⟨"§ 20, stk. 1", "9", 3⟩, ⟨"§ 20, stk. 1", "9", 5⟩, ⟨"§ 20, stk. 1", "11", 2⟩, ⟨"§ 20, stk. 1", "12", 0⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 1", "16", 1⟩, ⟨"§ 20, stk. 1", "16", 2⟩, ⟨"§ 20, stk. 1", "16", 3⟩, ⟨"§ 20, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260085405
