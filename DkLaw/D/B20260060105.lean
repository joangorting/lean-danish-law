import DkLaw.Basic

namespace DkLaw.D.B20260060105
open DkLaw

def law : Law :=
  ⟨"B20260060105", "/eli/lta/2026/601", "BEKH",
   "Bekendtgørelse om genteknologi og arbejdsmiljø", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 3, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 3, []⟩ .leaf)) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf))) "38" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 2, []⟩ (.node .leaf "41" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "5", 0⟩, ⟨"§ 11", "7", 1⟩, ⟨"§ 14, stk. 1", "7", 1⟩, ⟨"§ 17, stk. 3", "6", 0⟩, ⟨"§ 18", "6", 0⟩, ⟨"§ 20, stk. 1", "15", 1⟩, ⟨"§ 20, stk. 2", "15", 2⟩, ⟨"§ 23, stk. 2", "6", 0⟩, ⟨"§ 26, stk. 1", "21", 1⟩, ⟨"§ 26, stk. 2", "21", 2⟩, ⟨"§ 27, stk. 3", "27", 1⟩, ⟨"§ 27, stk. 3", "27", 2⟩, ⟨"§ 29, stk. 2", "11", 0⟩, ⟨"§ 31", "11", 0⟩, ⟨"§ 31", "17", 1⟩, ⟨"§ 31", "23", 1⟩, ⟨"§ 32, stk. 1", "11", 0⟩, ⟨"§ 32, stk. 1", "17", 0⟩, ⟨"§ 32, stk. 1", "23", 0⟩, ⟨"§ 32, stk. 3", "17", 3⟩, ⟨"§ 32, stk. 3", "23", 2⟩, ⟨"§ 34", "6", 0⟩, ⟨"§ 34", "28", 0⟩, ⟨"§ 35, stk. 1", "7", 1⟩, ⟨"§ 35, stk. 1", "15", 1⟩, ⟨"§ 35, stk. 1", "21", 1⟩, ⟨"§ 35, stk. 2", "7", 1⟩, ⟨"§ 35, stk. 2", "15", 1⟩, ⟨"§ 35, stk. 2", "21", 1⟩, ⟨"§ 36", "11", 0⟩, ⟨"§ 36", "17", 0⟩, ⟨"§ 36", "23", 0⟩, ⟨"§ 36", "6", 0⟩, ⟨"§ 39, stk. 1", "6", 0⟩, ⟨"§ 39, stk. 1", "7", 1⟩, ⟨"§ 39, stk. 1", "11", 0⟩, ⟨"§ 39, stk. 1", "12", 0⟩, ⟨"§ 39, stk. 1", "13", 0⟩, ⟨"§ 39, stk. 1", "15", 1⟩, ⟨"§ 39, stk. 1", "16", 1⟩, ⟨"§ 39, stk. 1", "17", 0⟩, ⟨"§ 39, stk. 1", "21", 1⟩, ⟨"§ 39, stk. 1", "23", 0⟩, ⟨"§ 39, stk. 1", "27", 1⟩, ⟨"§ 39, stk. 1", "27", 2⟩, ⟨"§ 39, stk. 1", "28", 0⟩, ⟨"§ 39, stk. 1", "32", 0⟩, ⟨"§ 39, stk. 1", "34", 0⟩, ⟨"§ 39, stk. 2", "7", 1⟩, ⟨"§ 39, stk. 2", "15", 1⟩, ⟨"§ 39, stk. 2", "21", 1⟩, ⟨"§ 41, stk. 1", "19", 1⟩, ⟨"§ 41, stk. 1", "25", 1⟩, ⟨"§ 41, stk. 1", "32", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260060105
