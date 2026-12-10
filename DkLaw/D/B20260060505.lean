import DkLaw.Basic

namespace DkLaw.D.B20260060505
open DkLaw

def law : Law :=
  ⟨"B20260060505", "/eli/lta/2026/605", "BEKH",
   "Bekendtgørelse om psykisk arbejdsmiljø", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 2, []⟩ (.node .leaf "34" ⟨"active", 2, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "9", 0⟩, ⟨"§ 2, stk. 2", "12", 0⟩, ⟨"§ 2, stk. 2", "28", 0⟩, ⟨"§ 2, stk. 2", "31", 0⟩, ⟨"§ 2, stk. 2", "34", 0⟩, ⟨"§ 2, stk. 2", "8", 0⟩, ⟨"§ 2, stk. 2", "22", 0⟩, ⟨"§ 2, stk. 2", "24", 0⟩, ⟨"§ 2, stk. 3", "9", 0⟩, ⟨"§ 2, stk. 3", "12", 0⟩, ⟨"§ 2, stk. 3", "28", 0⟩, ⟨"§ 2, stk. 3", "31", 0⟩, ⟨"§ 2, stk. 3", "34", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "11", 0⟩, ⟨"§ 3, stk. 1", "25", 0⟩, ⟨"§ 3, stk. 1", "31", 0⟩, ⟨"§ 3, stk. 1", "34", 0⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 14, stk. 2", "15", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 2", "18", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 2", "21", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 23, stk. 3", "24", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 36, stk. 1", "5", 0⟩, ⟨"§ 36, stk. 1", "8", 0⟩, ⟨"§ 36, stk. 1", "13", 0⟩, ⟨"§ 36, stk. 1", "16", 0⟩, ⟨"§ 36, stk. 1", "19", 0⟩, ⟨"§ 36, stk. 1", "22", 0⟩, ⟨"§ 36, stk. 1", "26", 0⟩, ⟨"§ 36, stk. 1", "28", 0⟩, ⟨"§ 36, stk. 1", "31", 0⟩, ⟨"§ 36, stk. 1", "33", 0⟩, ⟨"§ 36, stk. 2", "5", 0⟩, ⟨"§ 36, stk. 2", "11", 0⟩, ⟨"§ 36, stk. 2", "13", 0⟩, ⟨"§ 36, stk. 2", "16", 0⟩, ⟨"§ 36, stk. 2", "19", 0⟩, ⟨"§ 36, stk. 2", "26", 0⟩, ⟨"§ 36, stk. 2", "28", 0⟩, ⟨"§ 36, stk. 2", "31", 0⟩, ⟨"§ 36, stk. 2", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260060505
