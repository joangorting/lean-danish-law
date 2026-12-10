import DkLaw.Basic

namespace DkLaw.D.B20070129205
open DkLaw

def law : Law :=
  ⟨"B20070129205", "/eli/lta/2007/1292", "BEKH",
   "Bekendtgørelse om byggeskadeforsikring", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 6, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 4, []⟩ (.node .leaf "26" ⟨"active", 3, []⟩ .leaf)))) "27" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 4, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 3, []⟩ (.node .leaf "35" ⟨"active", 2, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "19", 0⟩, ⟨"§ 9, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 3", "12", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 17, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 20, stk. 1", "19", 2⟩, ⟨"§ 20, stk. 1", "27", 2⟩, ⟨"§ 27, stk. 1", "25", 0⟩, ⟨"§ 27, stk. 1", "26", 0⟩, ⟨"§ 27, stk. 1", "26", 2⟩, ⟨"§ 27, stk. 3", "19", 0⟩, ⟨"§ 28, stk. 3", "27", 2⟩, ⟨"§ 28, stk. 3", "20", 0⟩, ⟨"§ 29, stk. 2", "28", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 30, stk. 4", "30", 1⟩, ⟨"§ 30, stk. 4", "30", 2⟩, ⟨"§ 30, stk. 4", "30", 3⟩, ⟨"§ 31", "30", 2⟩, ⟨"§ 31", "30", 3⟩, ⟨"§ 32, stk. 1", "5", 0⟩, ⟨"§ 32, stk. 3", "32", 1⟩, ⟨"§ 33, stk. 1", "32", 0⟩, ⟨"§ 33, stk. 1", "27", 0⟩, ⟨"§ 33, stk. 1", "34", 0⟩, ⟨"§ 33, stk. 1", "37", 0⟩, ⟨"§ 33, stk. 2", "19", 2⟩, ⟨"§ 33, stk. 2", "27", 3⟩, ⟨"§ 33, stk. 2", "36", 0⟩, ⟨"§ 33, stk. 3", "32", 0⟩, ⟨"§ 34, stk. 1", "32", 0⟩, ⟨"§ 34, stk. 2", "32", 0⟩, ⟨"§ 34, stk. 2", "34", 1⟩, ⟨"§ 34, stk. 3", "32", 2⟩, ⟨"§ 34, stk. 3", "34", 1⟩, ⟨"§ 35, stk. 1", "25", 0⟩, ⟨"§ 35, stk. 1", "26", 0⟩, ⟨"§ 35, stk. 2", "27", 1⟩, ⟨"§ 35, stk. 2", "27", 3⟩, ⟨"§ 36", "25", 0⟩, ⟨"§ 36", "26", 0⟩, ⟨"§ 36", "32", 0⟩, ⟨"§ 37", "19", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070129205
