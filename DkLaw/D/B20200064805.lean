import DkLaw.Basic

namespace DkLaw.D.B20200064805
open DkLaw

def law : Law :=
  ⟨"B20200064805", "/eli/lta/2020/648", "BEKH",
   "Bekendtgørelse om tilskud til etablering af højhastighedsbredbånd i 2020", "Bredbåndspuljebekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 5, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 7, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 5, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 7, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "22", 6⟩, ⟨"§ 2, stk. 1", "5", 2⟩, ⟨"§ 3, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 5", "2", 1⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 2", "8", 2⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 3", "4", 4⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6", "4", 2⟩, ⟨"§ 6", "11", 2⟩, ⟨"§ 6", "11", 3⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "6", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 3", "9", 1⟩, ⟨"§ 15, stk. 2", "16", 0⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 2", "9", 1⟩, ⟨"§ 19, stk. 4", "16", 0⟩, ⟨"§ 20, stk. 1", "9", 1⟩, ⟨"§ 20, stk. 1", "17", 2⟩, ⟨"§ 20, stk. 1", "3", 6⟩, ⟨"§ 20, stk. 1", "7", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 22, stk. 4", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 3⟩, ⟨"§ 22, stk. 7", "22", 1⟩, ⟨"§ 22, stk. 7", "22", 2⟩, ⟨"§ 22, stk. 7", "22", 3⟩, ⟨"§ 22, stk. 7", "22", 4⟩, ⟨"§ 22, stk. 7", "22", 5⟩, ⟨"§ 22, stk. 7", "22", 6⟩, ⟨"§ 23, stk. 1", "3", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 24, stk. 4", "24", 2⟩, ⟨"§ 24, stk. 5", "24", 2⟩, ⟨"§ 25", "4", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200064805
