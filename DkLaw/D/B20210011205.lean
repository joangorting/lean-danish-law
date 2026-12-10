import DkLaw.Basic

namespace DkLaw.D.B20210011205
open DkLaw

def law : Law :=
  ⟨"B20210011205", "/eli/lta/2021/112", "BEKH",
   "Bekendtgørelse om seniorjob", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 9, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "16", 0⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 4", "2", 4⟩, ⟨"§ 4, stk. 7", "5", 3⟩, ⟨"§ 4, stk. 9", "4", 5⟩, ⟨"§ 4, stk. 9", "4", 6⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 2", "6", 3⟩, ⟨"§ 6, stk. 2", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 1⟩, ⟨"§ 6, stk. 6", "6", 2⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 7, stk. 6", "7", 1⟩, ⟨"§ 7, stk. 6", "7", 2⟩, ⟨"§ 8, stk. 1", "11", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 4", "7", 0⟩, ⟨"§ 14, stk. 4", "10", 0⟩, ⟨"§ 14, stk. 4", "15", 0⟩, ⟨"§ 14, stk. 4", "6", 0⟩, ⟨"§ 14, stk. 5", "8", 2⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16", "3", 0⟩, ⟨"§ 17, stk. 1", "18", 0⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 4", "18", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210011205
