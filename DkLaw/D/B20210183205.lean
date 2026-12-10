import DkLaw.Basic

namespace DkLaw.D.B20210183205
open DkLaw

def law : Law :=
  ⟨"B20210183205", "/eli/lta/2021/1832", "BEKH",
   "Bekendtgørelse om udstedelse af takografkort", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 7, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf))) "22" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "6", 0⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 1", "10", 3⟩, ⟨"§ 11, stk. 2", "10", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 16", "8", 1⟩, ⟨"§ 16", "8", 2⟩, ⟨"§ 17", "12", 1⟩, ⟨"§ 17", "12", 2⟩, ⟨"§ 18, stk. 2", "9", 1⟩, ⟨"§ 18, stk. 2", "9", 2⟩, ⟨"§ 18, stk. 2", "9", 3⟩, ⟨"§ 18, stk. 2", "10", 1⟩, ⟨"§ 18, stk. 2", "10", 2⟩, ⟨"§ 18, stk. 2", "9", 4⟩, ⟨"§ 18, stk. 2", "9", 5⟩, ⟨"§ 18, stk. 2", "11", 0⟩, ⟨"§ 18, stk. 3", "15", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 4", "9", 1⟩, ⟨"§ 19, stk. 4", "9", 2⟩, ⟨"§ 19, stk. 4", "9", 3⟩, ⟨"§ 19, stk. 4", "10", 1⟩, ⟨"§ 19, stk. 4", "10", 2⟩, ⟨"§ 19, stk. 4", "9", 4⟩, ⟨"§ 19, stk. 4", "9", 5⟩, ⟨"§ 19, stk. 4", "11", 0⟩, ⟨"§ 20, stk. 2", "9", 1⟩, ⟨"§ 20, stk. 2", "9", 2⟩, ⟨"§ 20, stk. 2", "9", 3⟩, ⟨"§ 20, stk. 2", "10", 1⟩, ⟨"§ 20, stk. 2", "10", 2⟩, ⟨"§ 20, stk. 2", "9", 4⟩, ⟨"§ 20, stk. 2", "9", 5⟩, ⟨"§ 20, stk. 2", "11", 0⟩, ⟨"§ 20, stk. 3", "15", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 21, stk. 1", "3", 0⟩, ⟨"§ 21, stk. 2", "8", 1⟩, ⟨"§ 21, stk. 2", "8", 2⟩, ⟨"§ 21, stk. 3", "9", 1⟩, ⟨"§ 21, stk. 3", "9", 2⟩, ⟨"§ 21, stk. 3", "9", 3⟩, ⟨"§ 21, stk. 3", "10", 1⟩, ⟨"§ 21, stk. 3", "10", 2⟩, ⟨"§ 21, stk. 3", "9", 4⟩, ⟨"§ 21, stk. 3", "9", 5⟩, ⟨"§ 21, stk. 3", "11", 0⟩, ⟨"§ 21, stk. 4", "15", 0⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 22, stk. 1", "21", 1⟩, ⟨"§ 22, stk. 1", "19", 2⟩, ⟨"§ 22, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 2", "19", 6⟩, ⟨"§ 22, stk. 3", "21", 1⟩, ⟨"§ 22, stk. 3", "20", 4⟩, ⟨"§ 27, stk. 1", "5", 4⟩, ⟨"§ 27, stk. 1", "13", 0⟩, ⟨"§ 27, stk. 1", "23", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210183205
