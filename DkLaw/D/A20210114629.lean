import DkLaw.Basic

namespace DkLaw.D.A20210114629
open DkLaw

def law : Law :=
  ⟨"A20210114629", "/eli/lta/2021/1146", "LBKH",
   "Bekendtgørelse af lov om undersøgelseskommissioner og granskningskommissioner", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "1 a" ⟨"active", 4, []⟩ .leaf) "1 b" ⟨"active", 1, []⟩ (.node .leaf "1 c" ⟨"active", 2, []⟩ .leaf)) "10" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "11" ⟨"active", 1, []⟩ .leaf) "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ (.node .leaf "14" ⟨"active", 1, []⟩ .leaf))) "15" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 5, []⟩ (.node .leaf "23" ⟨"active", 4, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 2, []⟩ .leaf))) "33" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"repealed", 0, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 3⟩, ⟨"§ 1 b", "3", 0⟩, ⟨"§ 1 b", "9", 0⟩, ⟨"§ 1 b", "14", 0⟩, ⟨"§ 1 b", "30", 0⟩, ⟨"§ 1 b", "31", 0⟩, ⟨"§ 2, stk. 5", "4", 4⟩, ⟨"§ 3, stk. 2", "1", 3⟩, ⟨"§ 5, stk. 1", "1", 3⟩, ⟨"§ 9, stk. 1", "12", 0⟩, ⟨"§ 9, stk. 2", "12", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 11", "12", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 16", "9", 0⟩, ⟨"§ 17, stk. 1", "9", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 2", "11", 0⟩, ⟨"§ 19, stk. 2", "12", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 23, stk. 1", "21", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 23, stk. 3", "21", 1⟩, ⟨"§ 23, stk. 4", "21", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26, stk. 1", "25", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27, stk. 1", "4", 5⟩, ⟨"§ 27, stk. 1", "5", 1⟩, ⟨"§ 28, stk. 2", "17", 0⟩, ⟨"§ 28, stk. 2", "19", 0⟩, ⟨"§ 28, stk. 3", "21", 3⟩, ⟨"§ 30, stk. 2", "30", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210114629
