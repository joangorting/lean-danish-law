import DkLaw.Basic

namespace DkLaw.D.A20250035529
open DkLaw

def law : Law :=
  ⟨"A20250035529", "/eli/lta/2025/355", "LBKH",
   "Bekendtgørelse af lov om afgift af hermetisk forseglede nikkel-cadmium-akkumulatorer (lukkede nikkel-cadmium-batterier)", "Batteriafgiftsloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"repealed", 0, []⟩ (.node (.node .leaf "14" ⟨"repealed", 0, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"repealed", 0, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 6, []⟩ .leaf) "19" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "20" ⟨"active", 7, []⟩ .leaf)) "21" ⟨"active", 2, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 4, []⟩ .leaf)))) "25" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"repealed", 0, []⟩ .leaf) "27" ⟨"repealed", 0, []⟩ .leaf) "28" ⟨"repealed", 0, []⟩ (.node .leaf "29" ⟨"repealed", 0, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 4, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "6", 0⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "7", 1⟩, ⟨"§ 9, stk. 1", "18", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 4", "3", 4⟩, ⟨"§ 11, stk. 4", "18", 6⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 12", "7", 0⟩, ⟨"§ 17, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 5", "11", 2⟩, ⟨"§ 18, stk. 6", "17", 1⟩, ⟨"§ 18, stk. 6", "18", 1⟩, ⟨"§ 19, stk. 1", "1", 0⟩, ⟨"§ 19, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 4", "2", 0⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 19, stk. 6", "9", 0⟩, ⟨"§ 19, stk. 6", "10", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 7", "20", 1⟩, ⟨"§ 21, stk. 2", "20", 0⟩, ⟨"§ 23", "3", 4⟩, ⟨"§ 23", "19", 1⟩, ⟨"§ 23", "19", 4⟩, ⟨"§ 23", "19", 5⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 4", "9", 1⟩, ⟨"§ 30", "18", 1⟩, ⟨"§ 32, stk. 1", "3", 1⟩, ⟨"§ 32, stk. 1", "11", 1⟩, ⟨"§ 32, stk. 1", "11", 2⟩, ⟨"§ 32, stk. 1", "11", 4⟩, ⟨"§ 32, stk. 1", "18", 1⟩, ⟨"§ 32, stk. 1", "20", 2⟩, ⟨"§ 32, stk. 1", "20", 3⟩, ⟨"§ 32, stk. 1", "20", 4⟩, ⟨"§ 32, stk. 1", "20", 5⟩, ⟨"§ 32, stk. 1", "23", 0⟩, ⟨"§ 32, stk. 1", "8", 0⟩, ⟨"§ 32, stk. 1", "9", 2⟩, ⟨"§ 32, stk. 1", "18", 4⟩, ⟨"§ 32, stk. 1", "15", 0⟩, ⟨"§ 34, stk. 1", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250035529
