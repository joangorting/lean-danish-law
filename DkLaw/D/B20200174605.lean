import DkLaw.Basic

namespace DkLaw.D.B20200174605
open DkLaw

def law : Law :=
  ⟨"B20200174605", "/eli/lta/2020/1746", "BEKH",
   "Bekendtgørelse om dyrevelfærdsmæssige mindstekrav til hold af heste", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)))) "26" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "8", 0⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 3", "8", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11", "24", 0⟩, ⟨"§ 18, stk. 2", "7", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 1", "19", 2⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 4", "26", 1⟩, ⟨"§ 26, stk. 5", "26", 4⟩, ⟨"§ 36, stk. 1", "3", 0⟩, ⟨"§ 36, stk. 1", "4", 1⟩, ⟨"§ 36, stk. 1", "5", 0⟩, ⟨"§ 36, stk. 1", "7", 0⟩, ⟨"§ 36, stk. 1", "8", 1⟩, ⟨"§ 36, stk. 1", "8", 2⟩, ⟨"§ 36, stk. 1", "9", 0⟩, ⟨"§ 36, stk. 1", "15", 0⟩, ⟨"§ 36, stk. 1", "16", 1⟩, ⟨"§ 36, stk. 1", "16", 2⟩, ⟨"§ 36, stk. 1", "16", 3⟩, ⟨"§ 36, stk. 1", "17", 0⟩, ⟨"§ 36, stk. 1", "20", 0⟩, ⟨"§ 36, stk. 1", "21", 1⟩, ⟨"§ 36, stk. 1", "22", 0⟩, ⟨"§ 36, stk. 1", "23", 1⟩, ⟨"§ 36, stk. 1", "24", 0⟩, ⟨"§ 36, stk. 1", "25", 2⟩, ⟨"§ 36, stk. 1", "26", 1⟩, ⟨"§ 36, stk. 1", "26", 3⟩, ⟨"§ 36, stk. 1", "27", 1⟩, ⟨"§ 36, stk. 1", "27", 2⟩, ⟨"§ 36, stk. 1", "28", 0⟩, ⟨"§ 36, stk. 1", "35", 0⟩, ⟨"§ 36, stk. 1", "25", 3⟩, ⟨"§ 36, stk. 2", "36", 1⟩, ⟨"§ 37, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200174605
