import DkLaw.Basic

namespace DkLaw.D.B20200190705
open DkLaw

def law : Law :=
  ⟨"B20200190705", "/eli/lta/2020/1907", "BEKH",
   "Bekendtgørelse om tilskud til fælles indsatser akvakultur", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 8, []⟩ .leaf))) "16" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 8, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 5, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 6", "2", 2⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "5", 4⟩, ⟨"§ 7", "11", 0⟩, ⟨"§ 7", "12", 0⟩, ⟨"§ 7", "2", 2⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 10, stk. 1", "2", 2⟩, ⟨"§ 10, stk. 1", "17", 0⟩, ⟨"§ 10, stk. 2", "11", 4⟩, ⟨"§ 10, stk. 2", "5", 5⟩, ⟨"§ 11, stk. 3", "5", 4⟩, ⟨"§ 11, stk. 4", "5", 6⟩, ⟨"§ 12", "15", 5⟩, ⟨"§ 12", "15", 6⟩, ⟨"§ 12", "14", 2⟩, ⟨"§ 12", "5", 2⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 4", "9", 0⟩, ⟨"§ 15, stk. 6", "5", 4⟩, ⟨"§ 15, stk. 6", "5", 6⟩, ⟨"§ 15, stk. 7", "11", 4⟩, ⟨"§ 15, stk. 8", "17", 1⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 17, stk. 2", "2", 2⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 7", "17", 5⟩, ⟨"§ 20, stk. 1", "10", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 20, stk. 5", "10", 1⟩, ⟨"§ 22, stk. 1", "17", 5⟩, ⟨"§ 23", "21", 0⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 24, stk. 1", "10", 1⟩, ⟨"§ 24, stk. 3", "10", 0⟩, ⟨"§ 25, stk. 2", "11", 4⟩, ⟨"§ 25, stk. 2", "10", 2⟩, ⟨"§ 26", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200190705
