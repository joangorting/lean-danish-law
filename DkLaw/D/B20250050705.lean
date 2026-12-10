import DkLaw.Basic

namespace DkLaw.D.B20250050705
open DkLaw

def law : Law :=
  ⟨"B20250050705", "/eli/lta/2025/507", "BEKH",
   "Bekendtgørelse om kvaliteten af færdigtilberedninger", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 3, []⟩ .leaf)))) "28" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf)) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 3, []⟩ .leaf))) "37" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "40" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "32", 2⟩, ⟨"§ 5, stk. 2", "18", 2⟩, ⟨"§ 7, stk. 2", "6", 1⟩, ⟨"§ 9, stk. 1", "9", 3⟩, ⟨"§ 14, stk. 1", "17", 0⟩, ⟨"§ 14, stk. 1", "22", 0⟩, ⟨"§ 14, stk. 1", "33", 0⟩, ⟨"§ 14, stk. 1", "34", 0⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 1", "33", 1⟩, ⟨"§ 15, stk. 1", "33", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "17", 2⟩, ⟨"§ 19", "17", 2⟩, ⟨"§ 31", "32", 1⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 34", "33", 1⟩, ⟨"§ 34", "33", 2⟩, ⟨"§ 35", "17", 2⟩, ⟨"§ 39, stk. 1", "3", 0⟩, ⟨"§ 39, stk. 1", "5", 0⟩, ⟨"§ 39, stk. 1", "6", 1⟩, ⟨"§ 39, stk. 1", "7", 0⟩, ⟨"§ 39, stk. 1", "9", 1⟩, ⟨"§ 39, stk. 1", "10", 0⟩, ⟨"§ 39, stk. 1", "13", 0⟩, ⟨"§ 39, stk. 1", "14", 1⟩, ⟨"§ 39, stk. 1", "14", 2⟩, ⟨"§ 39, stk. 1", "14", 4⟩, ⟨"§ 39, stk. 1", "15", 0⟩, ⟨"§ 39, stk. 1", "31", 0⟩, ⟨"§ 39, stk. 1", "32", 2⟩, ⟨"§ 39, stk. 1", "33", 0⟩, ⟨"§ 39, stk. 1", "36", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250050705
