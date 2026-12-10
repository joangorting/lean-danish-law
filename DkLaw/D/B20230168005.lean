import DkLaw.Basic

namespace DkLaw.D.B20230168005
open DkLaw

def law : Law :=
  ⟨"B20230168005", "/eli/lta/2023/1680", "BEKH",
   "Bekendtgørelse om barselsdagpenge til søfarende", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 5, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 2, []⟩ .leaf)) "31" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "6", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 2", "7", 2⟩, ⟨"§ 9, stk. 1", "7", 2⟩, ⟨"§ 10, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 2", "6", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "6", 3⟩, ⟨"§ 13", "6", 2⟩, ⟨"§ 15, stk. 1", "6", 3⟩, ⟨"§ 18, stk. 2", "19", 0⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22", "35", 0⟩, ⟨"§ 23, stk. 1", "15", 1⟩, ⟨"§ 23, stk. 3", "6", 3⟩, ⟨"§ 26, stk. 2", "27", 0⟩, ⟨"§ 26, stk. 2", "23", 3⟩, ⟨"§ 28, stk. 1", "29", 0⟩, ⟨"§ 30, stk. 1", "27", 0⟩, ⟨"§ 30, stk. 1", "31", 0⟩, ⟨"§ 30, stk. 2", "29", 0⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 31, stk. 3", "27", 0⟩, ⟨"§ 31, stk. 3", "31", 1⟩, ⟨"§ 31, stk. 3", "31", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230168005
