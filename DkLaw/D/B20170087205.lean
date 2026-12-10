import DkLaw.Basic

namespace DkLaw.D.B20170087205
open DkLaw

def law : Law :=
  ⟨"B20170087205", "/eli/lta/2017/872", "BEKH",
   "Bekendtgørelse om tilskud til landskabs- og biotopforbedrende beplantninger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 7, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 3", "12", 2⟩, ⟨"§ 7", "6", 3⟩, ⟨"§ 7", "6", 4⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 1", "8", 3⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11", "13", 0⟩, ⟨"§ 11", "15", 3⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 4", "8", 0⟩, ⟨"§ 14, stk. 1", "2", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 17", "18", 0⟩, ⟨"§ 18, stk. 2", "8", 0⟩, ⟨"§ 18, stk. 6", "18", 5⟩, ⟨"§ 19", "11", 0⟩, ⟨"§ 20, stk. 1", "15", 3⟩, ⟨"§ 21", "19", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 22", "11", 0⟩, ⟨"§ 23", "11", 0⟩, ⟨"§ 24, stk. 2", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170087205
