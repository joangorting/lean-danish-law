import DkLaw.Basic

namespace DkLaw.D.B20160047205
open DkLaw

def law : Law :=
  ⟨"B20160047205", "/eli/lta/2016/472", "BEKH",
   "Bekendtgørelse om eksponering for elektromagnetiske felter i forbindelse med arbejdet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 3, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 1, stk. 2", "10", 0⟩, ⟨"§ 1, stk. 2", "16", 0⟩, ⟨"§ 1, stk. 2", "17", 1⟩, ⟨"§ 1, stk. 2", "17", 2⟩, ⟨"§ 1, stk. 2", "19", 0⟩, ⟨"§ 1, stk. 2", "20", 1⟩, ⟨"§ 1, stk. 2", "20", 2⟩, ⟨"§ 5, stk. 3", "21", 0⟩, ⟨"§ 10, stk. 3", "20", 0⟩, ⟨"§ 11, stk. 2", "17", 1⟩, ⟨"§ 11, stk. 2", "17", 2⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 12", "18", 0⟩, ⟨"§ 12", "23", 2⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "21", 0⟩, ⟨"§ 13", "23", 2⟩, ⟨"§ 14", "11", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 14", "19", 0⟩, ⟨"§ 14", "21", 0⟩, ⟨"§ 14", "23", 2⟩, ⟨"§ 17, stk. 1", "11", 0⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 18", "12", 0⟩, ⟨"§ 18", "23", 0⟩, ⟨"§ 19", "14", 0⟩, ⟨"§ 20, stk. 1", "11", 0⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 21", "11", 0⟩, ⟨"§ 21", "14", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 2", "7", 1⟩, ⟨"§ 23, stk. 2", "17", 3⟩, ⟨"§ 23, stk. 2", "17", 4⟩, ⟨"§ 28, stk. 1", "4", 0⟩, ⟨"§ 28, stk. 1", "8", 0⟩, ⟨"§ 28, stk. 1", "10", 0⟩, ⟨"§ 28, stk. 1", "24", 0⟩, ⟨"§ 28, stk. 2", "4", 0⟩, ⟨"§ 28, stk. 2", "22", 0⟩, ⟨"§ 28, stk. 2", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160047205
