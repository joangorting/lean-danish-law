import DkLaw.Basic

namespace DkLaw.D.B20210234105
open DkLaw

def law : Law :=
  ⟨"B20210234105", "/eli/lta/2021/2341", "BEKH",
   "Bekendtgørelse om brandsyn", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 5, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 7, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 5, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 4, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 6, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 2", "6", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "9", 0⟩, ⟨"§ 4", "84", 0⟩, ⟨"§ 4", "85", 0⟩, ⟨"§ 6, stk. 1", "28", 3⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 6, stk. 2", "28", 4⟩, ⟨"§ 6, stk. 2", "10", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7", "15", 0⟩, ⟨"§ 14, stk. 1", "2", 3⟩, ⟨"§ 15, stk. 2", "14", 0⟩, ⟨"§ 15, stk. 3", "14", 0⟩, ⟨"§ 16, stk. 1", "14", 0⟩, ⟨"§ 16, stk. 2", "14", 0⟩, ⟨"§ 16, stk. 3", "14", 0⟩, ⟨"§ 18", "14", 0⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 19, stk. 3", "22", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20", "21", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "22", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 24, stk. 2", "24", 4⟩, ⟨"§ 24, stk. 2", "24", 5⟩, ⟨"§ 25", "24", 5⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "24", 4⟩, ⟨"§ 26, stk. 4", "24", 5⟩, ⟨"§ 27, stk. 1", "11", 2⟩, ⟨"§ 27, stk. 1", "11", 3⟩, ⟨"§ 27, stk. 1", "19", 1⟩, ⟨"§ 27, stk. 1", "19", 2⟩, ⟨"§ 27, stk. 3", "21", 0⟩, ⟨"§ 28, stk. 3", "6", 1⟩, ⟨"§ 28, stk. 3", "6", 5⟩, ⟨"§ 28, stk. 4", "6", 2⟩, ⟨"§ 28, stk. 4", "6", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 84", "missing_para"⟩, ⟨"§ 4", "§ 85", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210234105
