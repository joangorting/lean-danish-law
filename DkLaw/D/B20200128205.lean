import DkLaw.Basic

namespace DkLaw.D.B20200128205
open DkLaw

def law : Law :=
  ⟨"B20200128205", "/eli/lta/2020/1282", "BEKH",
   "Bekendtgørelse om sikring af havne", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 7, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 6, []⟩ .leaf) "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 4, []⟩ .leaf)) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "23" ⟨"active", 6, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 3, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 2, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 9, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 9, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "4", 5⟩, ⟨"§ 2", "21", 1⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "8", 2⟩, ⟨"§ 7, stk. 5", "12", 0⟩, ⟨"§ 7, stk. 7", "14", 0⟩, ⟨"§ 10, stk. 3", "9", 0⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 14, stk. 3", "11", 0⟩, ⟨"§ 14, stk. 3", "14", 3⟩, ⟨"§ 15, stk. 5", "15", 1⟩, ⟨"§ 15, stk. 5", "15", 3⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 1", "25", 0⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 18", "1", 0⟩, ⟨"§ 20", "17", 0⟩, ⟨"§ 21, stk. 1", "23", 0⟩, ⟨"§ 22, stk. 1", "21", 1⟩, ⟨"§ 22, stk. 3", "24", 2⟩, ⟨"§ 22, stk. 4", "21", 0⟩, ⟨"§ 22, stk. 4", "21", 1⟩, ⟨"§ 23, stk. 3", "21", 0⟩, ⟨"§ 24, stk. 1", "21", 0⟩, ⟨"§ 24, stk. 2", "21", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 28", "21", 1⟩, ⟨"§ 34, stk. 1", "3", 0⟩, ⟨"§ 34, stk. 1", "4", 1⟩, ⟨"§ 34, stk. 1", "4", 2⟩, ⟨"§ 34, stk. 1", "4", 7⟩, ⟨"§ 34, stk. 1", "7", 1⟩, ⟨"§ 34, stk. 1", "9", 1⟩, ⟨"§ 34, stk. 1", "9", 3⟩, ⟨"§ 34, stk. 1", "10", 0⟩, ⟨"§ 34, stk. 1", "11", 1⟩, ⟨"§ 34, stk. 1", "12", 3⟩, ⟨"§ 34, stk. 1", "14", 1⟩, ⟨"§ 34, stk. 1", "14", 3⟩, ⟨"§ 34, stk. 1", "14", 5⟩, ⟨"§ 34, stk. 1", "15", 1⟩, ⟨"§ 34, stk. 1", "15", 3⟩, ⟨"§ 34, stk. 1", "15", 5⟩, ⟨"§ 34, stk. 1", "23", 1⟩, ⟨"§ 34, stk. 1", "23", 4⟩, ⟨"§ 34, stk. 1", "23", 5⟩, ⟨"§ 34, stk. 1", "25", 1⟩, ⟨"§ 34, stk. 1", "25", 2⟩, ⟨"§ 34, stk. 1", "17", 0⟩, ⟨"§ 34, stk. 1", "11", 7⟩, ⟨"§ 34, stk. 1", "13", 0⟩, ⟨"§ 34, stk. 1", "21", 0⟩, ⟨"§ 34, stk. 1", "26", 0⟩, ⟨"§ 34, stk. 1", "32", 0⟩, ⟨"§ 34, stk. 2", "25", 0⟩, ⟨"§ 37, stk. 4", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200128205
