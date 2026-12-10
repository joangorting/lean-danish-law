import DkLaw.Basic

namespace DkLaw.D.B20260069205
open DkLaw

def law : Law :=
  ⟨"B20260069205", "/eli/lta/2026/692", "BEKH",
   "Bekendtgørelse om tilskud til etablering af højhastighedsbredbånd i 2026", "Bredbåndspuljebekendtgørelsen 2026",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 5, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 10, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 4, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "5", 1⟩, ⟨"§ 3, stk. 1", "22", 8⟩, ⟨"§ 3, stk. 1", "6", 2⟩, ⟨"§ 3, stk. 1", "4", 6⟩, ⟨"§ 4, stk. 1", "5", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "5", 1⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 4, stk. 7", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 2", "9", 2⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 3", "5", 4⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 6, stk. 4", "7", 0⟩, ⟨"§ 7", "3", 1⟩, ⟨"§ 7", "12", 2⟩, ⟨"§ 7", "12", 3⟩, ⟨"§ 7", "12", 4⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "5", 1⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "5", 1⟩, ⟨"§ 14, stk. 3", "10", 1⟩, ⟨"§ 16, stk. 2", "17", 0⟩, ⟨"§ 16, stk. 3", "17", 0⟩, ⟨"§ 17, stk. 3", "13", 3⟩, ⟨"§ 18, stk. 1", "14", 2⟩, ⟨"§ 18, stk. 2", "10", 1⟩, ⟨"§ 20, stk. 1", "10", 1⟩, ⟨"§ 20, stk. 1", "18", 2⟩, ⟨"§ 20, stk. 1", "8", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 1⟩, ⟨"§ 22, stk. 5", "22", 2⟩, ⟨"§ 22, stk. 5", "22", 3⟩, ⟨"§ 22, stk. 5", "22", 4⟩, ⟨"§ 22, stk. 9", "22", 1⟩, ⟨"§ 22, stk. 9", "22", 2⟩, ⟨"§ 22, stk. 9", "22", 3⟩, ⟨"§ 22, stk. 9", "22", 4⟩, ⟨"§ 22, stk. 9", "22", 5⟩, ⟨"§ 22, stk. 9", "22", 6⟩, ⟨"§ 22, stk. 9", "22", 7⟩, ⟨"§ 22, stk. 9", "22", 8⟩, ⟨"§ 23", "4", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 24, stk. 4", "24", 2⟩, ⟨"§ 25, stk. 2", "5", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260069205
