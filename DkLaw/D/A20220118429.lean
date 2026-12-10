import DkLaw.Basic

namespace DkLaw.D.A20220118429
open DkLaw

def law : Law :=
  ⟨"A20220118429", "/eli/lta/2022/1184", "LBKH",
   "Bekendtgørelse af lov om visse naturskader", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "1 a" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node (.node .leaf "10 a" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 5, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 6, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 8, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "22" ⟨"active", 7, []⟩ .leaf) "23" ⟨"active", 7, []⟩ .leaf) "24" ⟨"active", 4, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)))) "26" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 5, []⟩ .leaf) "28" ⟨"repealed", 0, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node (.node .leaf "29 a" ⟨"active", 3, []⟩ .leaf) "29 b" ⟨"active", 2, []⟩ .leaf)) "29 c" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 7, []⟩ (.node .leaf "32" ⟨"active", 2, []⟩ .leaf))) "33" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 8, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "6 a" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 6, []⟩ .leaf) "8 a" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1 a, stk. 2", "1 a", 1⟩, ⟨"§ 1 a, stk. 3", "1 a", 1⟩, ⟨"§ 1 a, stk. 3", "1 a", 2⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 2⟩, ⟨"§ 2, stk. 7", "21", 0⟩, ⟨"§ 2, stk. 8", "2", 7⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "24", 0⟩, ⟨"§ 4, stk. 1", "26", 3⟩, ⟨"§ 4, stk. 7", "2", 1⟩, ⟨"§ 4, stk. 7", "2", 2⟩, ⟨"§ 4, stk. 8", "4", 1⟩, ⟨"§ 4, stk. 8", "4", 2⟩, ⟨"§ 4, stk. 8", "4", 3⟩, ⟨"§ 4, stk. 8", "4", 4⟩, ⟨"§ 4, stk. 8", "4", 5⟩, ⟨"§ 4, stk. 8", "4", 6⟩, ⟨"§ 4, stk. 8", "4", 7⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14", "12", 2⟩, ⟨"§ 17", "16", 3⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 18, stk. 6", "11", 0⟩, ⟨"§ 19, stk. 1", "16", 3⟩, ⟨"§ 19, stk. 1", "18", 2⟩, ⟨"§ 19, stk. 1", "18", 4⟩, ⟨"§ 19, stk. 1", "18", 5⟩, ⟨"§ 22, stk. 3", "27", 2⟩, ⟨"§ 25, stk. 1", "6", 0⟩, ⟨"§ 25, stk. 3", "25", 1⟩, ⟨"§ 26, stk. 1", "25", 3⟩, ⟨"§ 26, stk. 3", "25", 3⟩, ⟨"§ 27, stk. 4", "24", 3⟩, ⟨"§ 27, stk. 5", "24", 3⟩, ⟨"§ 30, stk. 1", "1 a", 0⟩, ⟨"§ 31, stk. 1", "25", 1⟩, ⟨"§ 31, stk. 1", "25", 3⟩, ⟨"§ 31, stk. 1", "18", 1⟩, ⟨"§ 31, stk. 1", "18", 2⟩, ⟨"§ 31, stk. 6", "31", 5⟩, ⟨"§ 32, stk. 2", "29", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220118429
