import DkLaw.Basic

namespace DkLaw.D.B20250061305
open DkLaw

def law : Law :=
  ⟨"B20250061305", "/eli/lta/2025/613", "BEKH",
   "Bekendtgørelse om tilskud til etablering af højhastighedsbredbånd i 2025", "Bredbåndspuljebekendtgørelsen 2025",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 5, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 11, []⟩ .leaf))) "22" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 10, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 4, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 8, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 8, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 2⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "24", 8⟩, ⟨"§ 3, stk. 1", "6", 2⟩, ⟨"§ 3, stk. 1", "6", 3⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 4, stk. 7", "3", 1⟩, ⟨"§ 5, stk. 3", "4", 0⟩, ⟨"§ 5, stk. 3", "10", 2⟩, ⟨"§ 5, stk. 3", "10", 3⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 4", "5", 5⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 6, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 3", "3", 1⟩, ⟨"§ 6, stk. 5", "7", 0⟩, ⟨"§ 6, stk. 5", "8", 0⟩, ⟨"§ 6, stk. 8", "6", 2⟩, ⟨"§ 7", "3", 1⟩, ⟨"§ 7", "5", 3⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "13", 2⟩, ⟨"§ 7", "13", 3⟩, ⟨"§ 7", "13", 4⟩, ⟨"§ 8", "3", 1⟩, ⟨"§ 8", "5", 1⟩, ⟨"§ 8", "13", 2⟩, ⟨"§ 8", "13", 3⟩, ⟨"§ 8", "13", 4⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 10, stk. 2", "3", 1⟩, ⟨"§ 10, stk. 3", "3", 1⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "14", 0⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 3", "11", 1⟩, ⟨"§ 17, stk. 4", "18", 0⟩, ⟨"§ 18, stk. 3", "14", 3⟩, ⟨"§ 19, stk. 1", "15", 2⟩, ⟨"§ 19, stk. 2", "11", 1⟩, ⟨"§ 21, stk. 8", "21", 6⟩, ⟨"§ 21, stk. 8", "21", 7⟩, ⟨"§ 21, stk. 9", "18", 0⟩, ⟨"§ 22, stk. 1", "11", 1⟩, ⟨"§ 22, stk. 1", "19", 2⟩, ⟨"§ 22, stk. 1", "9", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 24, stk. 4", "24", 1⟩, ⟨"§ 24, stk. 5", "24", 2⟩, ⟨"§ 24, stk. 5", "24", 3⟩, ⟨"§ 24, stk. 5", "24", 4⟩, ⟨"§ 24, stk. 9", "24", 1⟩, ⟨"§ 24, stk. 9", "24", 2⟩, ⟨"§ 24, stk. 9", "24", 3⟩, ⟨"§ 24, stk. 9", "24", 4⟩, ⟨"§ 24, stk. 9", "24", 5⟩, ⟨"§ 24, stk. 9", "24", 6⟩, ⟨"§ 24, stk. 9", "24", 7⟩, ⟨"§ 24, stk. 9", "24", 8⟩, ⟨"§ 25, stk. 1", "4", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 26, stk. 4", "26", 2⟩, ⟨"§ 27, stk. 2", "5", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250061305
