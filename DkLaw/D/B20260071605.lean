import DkLaw.Basic

namespace DkLaw.D.B20260071605
open DkLaw

def law : Law :=
  ⟨"B20260071605", "/eli/lta/2026/716", "BEKH",
   "Bekendtgørelse om Ledningsejerregistret", "LER-bekendtgørelsen",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 5, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 6, []⟩ .leaf) "28" ⟨"active", 5, []⟩ (.node .leaf "29" ⟨"active", 5, []⟩ .leaf)))) "3" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "30" ⟨"active", 3, []⟩ .leaf) "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 2, []⟩ (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 2, []⟩ .leaf)) "35" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "36" ⟨"active", 4, []⟩ .leaf) "37" ⟨"active", 6, []⟩ .leaf) "38" ⟨"active", 3, []⟩ (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf))) "40" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "41" ⟨"active", 2, []⟩ .leaf) "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 1, []⟩ (.node (.node .leaf "44" ⟨"active", 2, []⟩ .leaf) "45" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "7", 0⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 5", "12", 3⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 1", "16", 0⟩, ⟨"§ 15, stk. 4", "17", 0⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 22, stk. 2", "23", 0⟩, ⟨"§ 22, stk. 2", "30", 0⟩, ⟨"§ 22, stk. 3", "23", 0⟩, ⟨"§ 22, stk. 3", "30", 0⟩, ⟨"§ 26, stk. 1", "26", 3⟩, ⟨"§ 27, stk. 1", "27", 2⟩, ⟨"§ 28, stk. 1", "28", 2⟩, ⟨"§ 29, stk. 4", "29", 3⟩, ⟨"§ 29, stk. 4", "29", 1⟩, ⟨"§ 30, stk. 1", "23", 1⟩, ⟨"§ 33, stk. 2", "34", 0⟩, ⟨"§ 33, stk. 2", "33", 1⟩, ⟨"§ 34, stk. 2", "33", 0⟩, ⟨"§ 34, stk. 2", "34", 1⟩, ⟨"§ 35", "33", 0⟩, ⟨"§ 35", "34", 0⟩, ⟨"§ 44, stk. 1", "1", 1⟩, ⟨"§ 44, stk. 1", "9", 1⟩, ⟨"§ 44, stk. 1", "9", 2⟩, ⟨"§ 44, stk. 1", "9", 4⟩, ⟨"§ 44, stk. 1", "3", 2⟩, ⟨"§ 44, stk. 1", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260071605
