import DkLaw.Basic

namespace DkLaw.D.B20200094605
open DkLaw

def law : Law :=
  ⟨"B20200094605", "/eli/lta/2020/946", "BEKH",
   "Bekendtgørelse om vedtægt for DR", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 8, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 6, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "30" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 10, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 4, []⟩ (.node .leaf "34" ⟨"active", 5, []⟩ .leaf))) "35" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "5", 0⟩, ⟨"§ 11, stk. 5", "10", 0⟩, ⟨"§ 13, stk. 6", "13", 1⟩, ⟨"§ 14, stk. 7", "14", 6⟩, ⟨"§ 20, stk. 3", "35", 1⟩, ⟨"§ 21, stk. 1", "14", 3⟩, ⟨"§ 21, stk. 1", "14", 4⟩, ⟨"§ 21, stk. 2", "35", 1⟩, ⟨"§ 23, stk. 1", "14", 2⟩, ⟨"§ 23, stk. 1", "14", 3⟩, ⟨"§ 23, stk. 1", "14", 4⟩, ⟨"§ 23, stk. 1", "14", 5⟩, ⟨"§ 23, stk. 1", "13", 3⟩, ⟨"§ 26", "27", 1⟩, ⟨"§ 26", "35", 2⟩, ⟨"§ 27, stk. 1", "26", 0⟩, ⟨"§ 27, stk. 6", "27", 5⟩, ⟨"§ 35, stk. 2", "20", 1⟩, ⟨"§ 35, stk. 2", "20", 2⟩, ⟨"§ 35, stk. 2", "21", 1⟩, ⟨"§ 35, stk. 2", "26", 0⟩, ⟨"§ 35, stk. 2", "35", 1⟩, ⟨"§ 37, stk. 3", "31", 8⟩, ⟨"§ 37, stk. 4", "6", 0⟩, ⟨"§ 37, stk. 4", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200094605
