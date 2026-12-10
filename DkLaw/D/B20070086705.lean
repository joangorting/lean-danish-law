import DkLaw.Basic

namespace DkLaw.D.B20070086705
open DkLaw

def law : Law :=
  ⟨"B20070086705", "/eli/lta/2007/867", "BEKH",
   "Bekendtgørelse om fredning og vildtreservat i Vadehavet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 3", "6", 0⟩, ⟨"§ 4, stk. 3", "11", 0⟩, ⟨"§ 4, stk. 3", "12", 0⟩, ⟨"§ 5, stk. 1", "2", 3⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 6", "5", 1⟩, ⟨"§ 6", "5", 2⟩, ⟨"§ 6", "5", 5⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 7, stk. 6", "7", 3⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 2", "11", 1⟩, ⟨"§ 13, stk. 2", "12", 2⟩, ⟨"§ 13, stk. 2", "12", 4⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "4", 1⟩, ⟨"§ 14, stk. 1", "5", 1⟩, ⟨"§ 14, stk. 1", "5", 2⟩, ⟨"§ 14, stk. 1", "5", 5⟩, ⟨"§ 14, stk. 1", "7", 1⟩, ⟨"§ 14, stk. 1", "7", 2⟩, ⟨"§ 14, stk. 1", "7", 5⟩, ⟨"§ 14, stk. 1", "7", 6⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "10", 4⟩, ⟨"§ 14, stk. 1", "12", 1⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 2", "8", 0⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "4", 1⟩, ⟨"§ 16, stk. 1", "5", 1⟩, ⟨"§ 16, stk. 1", "5", 2⟩, ⟨"§ 16, stk. 1", "5", 5⟩, ⟨"§ 16, stk. 1", "7", 1⟩, ⟨"§ 16, stk. 1", "7", 2⟩, ⟨"§ 16, stk. 1", "7", 5⟩, ⟨"§ 16, stk. 1", "7", 6⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 1", "9", 2⟩, ⟨"§ 16, stk. 1", "10", 3⟩, ⟨"§ 16, stk. 1", "10", 4⟩, ⟨"§ 16, stk. 1", "12", 1⟩, ⟨"§ 16, stk. 1", "13", 1⟩, ⟨"§ 16, stk. 1", "4", 2⟩, ⟨"§ 16, stk. 1", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070086705
