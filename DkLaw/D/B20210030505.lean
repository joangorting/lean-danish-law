import DkLaw.Basic

namespace DkLaw.D.B20210030505
open DkLaw

def law : Law :=
  ⟨"B20210030505", "/eli/lta/2021/305", "BEKH",
   "Bekendtgørelse om lægemiddelberedskabet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 3", "18", 0⟩, ⟨"§ 3, stk. 4", "20", 0⟩, ⟨"§ 3, stk. 4", "20", 1⟩, ⟨"§ 4, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "1", 3⟩, ⟨"§ 5", "1", 3⟩, ⟨"§ 6", "1", 3⟩, ⟨"§ 7", "1", 3⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 12, stk. 2", "10", 3⟩, ⟨"§ 12, stk. 2", "10", 4⟩, ⟨"§ 12, stk. 2", "10", 5⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 18, stk. 4", "18", 2⟩, ⟨"§ 19", "1", 3⟩, ⟨"§ 19", "17", 0⟩, ⟨"§ 20, stk. 2", "17", 0⟩, ⟨"§ 20, stk. 2", "18", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "1", 3⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 22, stk. 1", "1", 3⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 26, stk. 1", "10", 3⟩, ⟨"§ 26, stk. 1", "10", 5⟩, ⟨"§ 26, stk. 1", "22", 2⟩, ⟨"§ 26, stk. 1", "4", 1⟩, ⟨"§ 26, stk. 1", "4", 4⟩, ⟨"§ 26, stk. 1", "5", 0⟩, ⟨"§ 26, stk. 1", "9", 0⟩, ⟨"§ 26, stk. 1", "10", 0⟩, ⟨"§ 26, stk. 1", "12", 1⟩, ⟨"§ 26, stk. 1", "12", 2⟩, ⟨"§ 26, stk. 1", "12", 3⟩, ⟨"§ 26, stk. 1", "14", 0⟩, ⟨"§ 26, stk. 1", "15", 0⟩, ⟨"§ 26, stk. 1", "16", 1⟩, ⟨"§ 26, stk. 1", "16", 2⟩, ⟨"§ 26, stk. 1", "18", 3⟩, ⟨"§ 26, stk. 1", "19", 0⟩, ⟨"§ 26, stk. 1", "21", 2⟩, ⟨"§ 26, stk. 1", "22", 1⟩, ⟨"§ 26, stk. 1", "24", 1⟩, ⟨"§ 26, stk. 1", "17", 1⟩, ⟨"§ 26, stk. 1", "21", 1⟩, ⟨"§ 26, stk. 1", "4", 2⟩, ⟨"§ 26, stk. 1", "4", 3⟩, ⟨"§ 26, stk. 1", "16", 3⟩, ⟨"§ 26, stk. 1", "17", 0⟩, ⟨"§ 26, stk. 1", "18", 1⟩, ⟨"§ 26, stk. 1", "18", 2⟩, ⟨"§ 26, stk. 1", "21", 3⟩, ⟨"§ 26, stk. 1", "11", 0⟩, ⟨"§ 26, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210030505
