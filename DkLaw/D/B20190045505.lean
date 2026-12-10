import DkLaw.Basic

namespace DkLaw.D.B20190045505
open DkLaw

def law : Law :=
  ⟨"B20190045505", "/eli/lta/2019/455", "BEKH",
   "Bekendtgørelse om tilskud til etablering af højhastighedsbredbånd i 2019", "Bredbåndspuljebekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 5, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 7, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 5, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 1⟩, ⟨"§ 1, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "21", 6⟩, ⟨"§ 2, stk. 1", "4", 2⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 3", "3", 4⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 4, stk. 3", "5", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 5", "10", 2⟩, ⟨"§ 5", "10", 3⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 3", "8", 1⟩, ⟨"§ 14, stk. 2", "15", 0⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 2", "8", 1⟩, ⟨"§ 18, stk. 4", "15", 0⟩, ⟨"§ 19, stk. 1", "8", 1⟩, ⟨"§ 19, stk. 1", "16", 2⟩, ⟨"§ 19, stk. 1", "1", 6⟩, ⟨"§ 19, stk. 1", "6", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "21", 2⟩, ⟨"§ 21, stk. 4", "21", 3⟩, ⟨"§ 21, stk. 7", "21", 1⟩, ⟨"§ 21, stk. 7", "21", 2⟩, ⟨"§ 21, stk. 7", "21", 3⟩, ⟨"§ 21, stk. 7", "21", 4⟩, ⟨"§ 21, stk. 7", "21", 5⟩, ⟨"§ 21, stk. 7", "21", 6⟩, ⟨"§ 22, stk. 1", "1", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 23, stk. 4", "23", 2⟩, ⟨"§ 23, stk. 5", "23", 2⟩, ⟨"§ 24", "3", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190045505
