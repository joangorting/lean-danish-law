import DkLaw.Basic

namespace DkLaw.D.B20160145905
open DkLaw

def law : Law :=
  ⟨"B20160145905", "/eli/lta/2016/1459", "BEKH",
   "Bekendtgørelse om kommerciel lokalradiovirksomhed", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 10, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 5, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "5", 1⟩, ⟨"§ 2, stk. 3", "5", 1⟩, ⟨"§ 4, stk. 4", "5", 0⟩, ⟨"§ 4, stk. 4", "8", 0⟩, ⟨"§ 4, stk. 4", "9", 2⟩, ⟨"§ 4, stk. 4", "9", 3⟩, ⟨"§ 4, stk. 4", "9", 4⟩, ⟨"§ 4, stk. 4", "9", 5⟩, ⟨"§ 4, stk. 4", "9", 6⟩, ⟨"§ 4, stk. 4", "11", 0⟩, ⟨"§ 4, stk. 4", "13", 0⟩, ⟨"§ 4, stk. 4", "14", 0⟩, ⟨"§ 4, stk. 4", "15", 1⟩, ⟨"§ 4, stk. 4", "15", 2⟩, ⟨"§ 4, stk. 4", "15", 3⟩, ⟨"§ 4, stk. 4", "15", 4⟩, ⟨"§ 4, stk. 4", "15", 5⟩, ⟨"§ 4, stk. 4", "15", 6⟩, ⟨"§ 4, stk. 4", "15", 7⟩, ⟨"§ 4, stk. 4", "15", 8⟩, ⟨"§ 4, stk. 4", "17", 2⟩, ⟨"§ 4, stk. 4", "18", 0⟩, ⟨"§ 4, stk. 4", "22", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 4", "22", 0⟩, ⟨"§ 6, stk. 1", "4", 4⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 3", "15", 6⟩, ⟨"§ 7, stk. 4", "25", 0⟩, ⟨"§ 7, stk. 4", "5", 2⟩, ⟨"§ 8, stk. 1", "22", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "5", 1⟩, ⟨"§ 9, stk. 4", "5", 1⟩, ⟨"§ 9, stk. 4", "5", 2⟩, ⟨"§ 9, stk. 6", "10", 2⟩, ⟨"§ 15, stk. 6", "14", 0⟩, ⟨"§ 17, stk. 2", "18", 0⟩, ⟨"§ 20, stk. 1", "4", 2⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 21, stk. 1", "20", 3⟩, ⟨"§ 21, stk. 1", "20", 4⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 22, stk. 1", "21", 2⟩, ⟨"§ 25", "42", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 25", "§ 42", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160145905
