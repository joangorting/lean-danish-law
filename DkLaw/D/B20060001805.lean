import DkLaw.Basic

namespace DkLaw.D.B20060001805
open DkLaw

def law : Law :=
  ⟨"B20060001805", "/eli/lta/2006/18", "BEKH",
   "Bekendtgørelse om besætningsmedlemmers udsættelse for støj (Støjbekendtgørelsen)", "Støjbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 5, []⟩ (.node .leaf "23" ⟨"active", 6, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "13", 0⟩, ⟨"§ 6, stk. 1", "14", 0⟩, ⟨"§ 6, stk. 1", "20", 2⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "18", 0⟩, ⟨"§ 7, stk. 1", "20", 3⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 3", "3", 0⟩, ⟨"§ 9, stk. 3", "4", 0⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "15", 0⟩, ⟨"§ 11, stk. 2", "21", 2⟩, ⟨"§ 14, stk. 1", "6", 2⟩, ⟨"§ 15", "12", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 2", "4", 2⟩, ⟨"§ 18, stk. 2", "6", 2⟩, ⟨"§ 18, stk. 2", "7", 2⟩, ⟨"§ 18, stk. 2", "9", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "13", 0⟩, ⟨"§ 19", "16", 0⟩, ⟨"§ 20, stk. 2", "6", 2⟩, ⟨"§ 20, stk. 3", "7", 2⟩, ⟨"§ 23, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 1", "7", 0⟩, ⟨"§ 23, stk. 1", "9", 0⟩, ⟨"§ 23, stk. 1", "20", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 5", "6", 3⟩, ⟨"§ 23, stk. 6", "21", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060001805
