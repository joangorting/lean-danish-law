import DkLaw.Basic

namespace DkLaw.D.B20200192305
open DkLaw

def law : Law :=
  ⟨"B20200192305", "/eli/lta/2020/1923", "BEKH",
   "Bekendtgørelse for Færøerne om Garantiformuens dækning af indskydere og investorer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 5, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 5, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 4, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "14", 0⟩, ⟨"§ 1, stk. 3", "15", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 1", "9", 0⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 4, stk. 3", "13", 0⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "15", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 13", "1", 1⟩, ⟨"§ 14, stk. 1", "1", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "1", 1⟩, ⟨"§ 15, stk. 2", "1", 2⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 2⟩, ⟨"§ 17", "1", 1⟩, ⟨"§ 19, stk. 2", "1", 1⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "23", 2⟩, ⟨"§ 20", "23", 3⟩, ⟨"§ 20", "23", 4⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "6", 0⟩, ⟨"§ 21, stk. 4", "8", 0⟩, ⟨"§ 21, stk. 5", "21", 1⟩, ⟨"§ 22", "21", 1⟩, ⟨"§ 22", "9", 1⟩, ⟨"§ 22", "23", 0⟩, ⟨"§ 23, stk. 1", "21", 1⟩, ⟨"§ 23, stk. 4", "21", 1⟩, ⟨"§ 24, stk. 1", "23", 2⟩, ⟨"§ 24, stk. 1", "23", 3⟩, ⟨"§ 24, stk. 1", "23", 4⟩, ⟨"§ 25, stk. 1", "21", 1⟩, ⟨"§ 25, stk. 2", "21", 1⟩, ⟨"§ 25, stk. 3", "21", 1⟩, ⟨"§ 27, stk. 2", "21", 1⟩, ⟨"§ 27, stk. 2", "21", 2⟩, ⟨"§ 27, stk. 2", "22", 0⟩, ⟨"§ 27, stk. 2", "24", 0⟩, ⟨"§ 27, stk. 2", "25", 1⟩, ⟨"§ 27, stk. 2", "27", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200192305
