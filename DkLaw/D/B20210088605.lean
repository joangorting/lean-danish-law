import DkLaw.Basic

namespace DkLaw.D.B20210088605
open DkLaw

def law : Law :=
  ⟨"B20210088605", "/eli/lta/2021/886", "BEKH",
   "Bekendtgørelse om tilskud til etablering af højhastighedsbredbånd i 2021", "Bredbåndspuljebekendtgørelsen 2021",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 5, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 11, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 7, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 5, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 7, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "23", 6⟩, ⟨"§ 3, stk. 1", "6", 2⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 5", "3", 1⟩, ⟨"§ 4, stk. 5", "3", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 2", "9", 2⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 3", "5", 4⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 3", "7", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "5", 2⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "12", 2⟩, ⟨"§ 7", "12", 3⟩, ⟨"§ 7", "4", 5⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "13", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 3", "10", 1⟩, ⟨"§ 16, stk. 4", "17", 0⟩, ⟨"§ 17, stk. 3", "13", 3⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 2", "10", 1⟩, ⟨"§ 20, stk. 8", "20", 7⟩, ⟨"§ 20, stk. 8", "20", 8⟩, ⟨"§ 20, stk. 9", "17", 0⟩, ⟨"§ 21, stk. 1", "10", 1⟩, ⟨"§ 21, stk. 1", "18", 2⟩, ⟨"§ 21, stk. 1", "4", 6⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 4", "23", 2⟩, ⟨"§ 23, stk. 4", "23", 3⟩, ⟨"§ 23, stk. 7", "23", 1⟩, ⟨"§ 23, stk. 7", "23", 2⟩, ⟨"§ 23, stk. 7", "23", 3⟩, ⟨"§ 23, stk. 7", "23", 4⟩, ⟨"§ 23, stk. 7", "23", 5⟩, ⟨"§ 23, stk. 7", "23", 6⟩, ⟨"§ 24, stk. 1", "4", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 25, stk. 3", "25", 2⟩, ⟨"§ 25, stk. 4", "25", 2⟩, ⟨"§ 25, stk. 5", "25", 2⟩, ⟨"§ 26", "5", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210088605
