import DkLaw.Basic

namespace DkLaw.D.B20210151605
open DkLaw

def law : Law :=
  ⟨"B20210151605", "/eli/lta/2021/1516", "BEKH",
   "Bekendtgørelse om ikkekommerciel lokalradiovirksomhed", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 10, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "5", 1⟩, ⟨"§ 2, stk. 4", "5", 1⟩, ⟨"§ 4, stk. 4", "5", 0⟩, ⟨"§ 4, stk. 4", "9", 0⟩, ⟨"§ 4, stk. 4", "10", 2⟩, ⟨"§ 4, stk. 4", "10", 4⟩, ⟨"§ 4, stk. 4", "10", 5⟩, ⟨"§ 4, stk. 4", "11", 0⟩, ⟨"§ 4, stk. 4", "13", 0⟩, ⟨"§ 4, stk. 4", "14", 0⟩, ⟨"§ 4, stk. 4", "15", 1⟩, ⟨"§ 4, stk. 4", "15", 2⟩, ⟨"§ 4, stk. 4", "15", 3⟩, ⟨"§ 4, stk. 4", "15", 4⟩, ⟨"§ 4, stk. 4", "15", 5⟩, ⟨"§ 4, stk. 4", "15", 6⟩, ⟨"§ 4, stk. 4", "15", 7⟩, ⟨"§ 4, stk. 4", "15", 8⟩, ⟨"§ 4, stk. 4", "17", 2⟩, ⟨"§ 4, stk. 4", "17", 3⟩, ⟨"§ 4, stk. 4", "17", 5⟩, ⟨"§ 4, stk. 4", "17", 6⟩, ⟨"§ 4, stk. 4", "17", 7⟩, ⟨"§ 4, stk. 4", "18", 0⟩, ⟨"§ 4, stk. 4", "19", 3⟩, ⟨"§ 4, stk. 4", "19", 4⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 1", "4", 4⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 1", "2", 2⟩, ⟨"§ 9, stk. 2", "15", 6⟩, ⟨"§ 9, stk. 3", "21", 0⟩, ⟨"§ 10, stk. 2", "14", 0⟩, ⟨"§ 10, stk. 4", "2", 2⟩, ⟨"§ 10, stk. 5", "5", 1⟩, ⟨"§ 10, stk. 5", "5", 2⟩, ⟨"§ 10, stk. 7", "12", 2⟩, ⟨"§ 15, stk. 6", "14", 0⟩, ⟨"§ 17, stk. 2", "11", 0⟩, ⟨"§ 17, stk. 2", "11", 3⟩, ⟨"§ 17, stk. 5", "10", 3⟩, ⟨"§ 17, stk. 5", "17", 2⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "4", 0⟩, ⟨"§ 18, stk. 3", "11", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 21", "42", 0⟩, ⟨"§ 22", "1", 0⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 23, stk. 4", "23", 2⟩, ⟨"§ 25", "24", 0⟩, ⟨"§ 31", "50", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 21", "§ 42", "missing_para"⟩, ⟨"§ 31", "§ 50", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210151605
