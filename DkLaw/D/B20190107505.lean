import DkLaw.Basic

namespace DkLaw.D.B20190107505
open DkLaw

def law : Law :=
  ⟨"B20190107505", "/eli/lta/2019/1075", "BEKH",
   "Bekendtgørelse om anvendelse af anden tvang end frihedsberøvelse på psykiatriske afdelinger", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 10, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 7, []⟩ .leaf) "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 3, []⟩ .leaf)))) "29" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "30" ⟨"active", 3, []⟩ .leaf) "31" ⟨"active", 1, []⟩ (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 4, []⟩ .leaf)) "34" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 2, []⟩ (.node .leaf "38" ⟨"active", 5, []⟩ .leaf))) "39" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "40" ⟨"active", 7, []⟩ .leaf) "41" ⟨"active", 5, []⟩ (.node .leaf "42" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 7", "1", 1⟩, ⟨"§ 8", "1", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 16, stk. 5", "16", 1⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 16, stk. 5", "16", 3⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 16, stk. 6", "16", 2⟩, ⟨"§ 16, stk. 6", "16", 3⟩, ⟨"§ 16, stk. 6", "16", 4⟩, ⟨"§ 16, stk. 7", "16", 2⟩, ⟨"§ 16, stk. 7", "16", 3⟩, ⟨"§ 16, stk. 7", "16", 4⟩, ⟨"§ 19", "18", 1⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 29, stk. 3", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 30, stk. 1", "28", 0⟩, ⟨"§ 30, stk. 1", "29", 0⟩, ⟨"§ 31", "29", 0⟩, ⟨"§ 33, stk. 3", "33", 2⟩, ⟨"§ 35", "32", 2⟩, ⟨"§ 40, stk. 1", "21", 0⟩, ⟨"§ 40, stk. 2", "40", 1⟩, ⟨"§ 40, stk. 5", "40", 1⟩, ⟨"§ 40, stk. 6", "40", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190107505
