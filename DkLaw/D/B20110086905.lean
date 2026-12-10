import DkLaw.Basic

namespace DkLaw.D.B20110086905
open DkLaw

def law : Law :=
  ⟨"B20110086905", "/eli/lta/2011/869", "BEKH",
   "Bekendtgørelse om mærkning m.m. af lægemidler", "Mærkningsbekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)) "23" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 7, []⟩ .leaf) "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 4, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node (.node .leaf "31" ⟨"active", 6, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf)) "33" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 4, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 2, []⟩ .leaf))) "38" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf) "40" ⟨"active", 2, []⟩ (.node .leaf "41" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 9, stk. 2", "35", 3⟩, ⟨"§ 17, stk. 1", "22", 0⟩, ⟨"§ 17, stk. 1", "22", 2⟩, ⟨"§ 17, stk. 1", "24", 0⟩, ⟨"§ 17, stk. 1", "22", 1⟩, ⟨"§ 17, stk. 1", "25", 0⟩, ⟨"§ 17, stk. 1", "26", 0⟩, ⟨"§ 17, stk. 1", "27", 0⟩, ⟨"§ 17, stk. 1", "28", 0⟩, ⟨"§ 17, stk. 1", "29", 0⟩, ⟨"§ 17, stk. 1", "31", 0⟩, ⟨"§ 17, stk. 1", "32", 0⟩, ⟨"§ 17, stk. 1", "33", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21", "24", 4⟩, ⟨"§ 24, stk. 5", "24", 1⟩, ⟨"§ 24, stk. 5", "24", 4⟩, ⟨"§ 27, stk. 4", "24", 0⟩, ⟨"§ 29, stk. 2", "1", 1⟩, ⟨"§ 31, stk. 1", "11", 0⟩, ⟨"§ 34", "11", 0⟩, ⟨"§ 35, stk. 1", "22", 0⟩, ⟨"§ 35, stk. 1", "24", 0⟩, ⟨"§ 35, stk. 1", "32", 0⟩, ⟨"§ 35, stk. 2", "29", 6⟩, ⟨"§ 35, stk. 4", "5", 1⟩, ⟨"§ 36", "11", 0⟩, ⟨"§ 37, stk. 1", "22", 0⟩, ⟨"§ 37, stk. 1", "24", 0⟩, ⟨"§ 37, stk. 1", "32", 0⟩, ⟨"§ 37, stk. 2", "37", 1⟩, ⟨"§ 40, stk. 1", "3", 0⟩, ⟨"§ 40, stk. 1", "4", 1⟩, ⟨"§ 40, stk. 1", "5", 1⟩, ⟨"§ 40, stk. 1", "6", 1⟩, ⟨"§ 40, stk. 1", "7", 0⟩, ⟨"§ 40, stk. 1", "10", 0⟩, ⟨"§ 40, stk. 1", "12", 0⟩, ⟨"§ 40, stk. 1", "16", 0⟩, ⟨"§ 40, stk. 1", "24", 0⟩, ⟨"§ 40, stk. 1", "25", 1⟩, ⟨"§ 40, stk. 1", "25", 2⟩, ⟨"§ 40, stk. 1", "26", 0⟩, ⟨"§ 40, stk. 1", "38", 0⟩, ⟨"§ 40, stk. 1", "39", 0⟩, ⟨"§ 41, stk. 3", "31", 6⟩, ⟨"§ 41, stk. 3", "35", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110086905
