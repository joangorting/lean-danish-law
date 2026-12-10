import DkLaw.Basic

namespace DkLaw.D.B20250160805
open DkLaw

def law : Law :=
  ⟨"B20250160805", "/eli/lta/2025/1608", "BEKH",
   "Bekendtgørelse om cannabismellemprodukter", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 6, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 5, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)))) "30" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 3, []⟩ (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf)) "36" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 4, []⟩ .leaf) "39" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 3, []⟩ .leaf))) "41" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 4, []⟩ .leaf) "43" ⟨"active", 3, []⟩ .leaf) "44" ⟨"active", 1, []⟩ (.node (.node .leaf "45" ⟨"active", 2, []⟩ .leaf) "46" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 8", "4", 1⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 13", "10", 2⟩, ⟨"§ 23, stk. 4", "23", 1⟩, ⟨"§ 25, stk. 1", "22", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 25, stk. 3", "25", 1⟩, ⟨"§ 25, stk. 4", "25", 1⟩, ⟨"§ 25, stk. 4", "25", 2⟩, ⟨"§ 25, stk. 4", "25", 3⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 34", "26", 0⟩, ⟨"§ 34", "27", 0⟩, ⟨"§ 35, stk. 2", "35", 1⟩, ⟨"§ 38, stk. 2", "21", 0⟩, ⟨"§ 38, stk. 2", "22", 0⟩, ⟨"§ 42, stk. 4", "42", 1⟩, ⟨"§ 43, stk. 3", "43", 1⟩, ⟨"§ 45, stk. 1", "8", 0⟩, ⟨"§ 45, stk. 1", "9", 0⟩, ⟨"§ 45, stk. 1", "10", 0⟩, ⟨"§ 45, stk. 1", "12", 0⟩, ⟨"§ 45, stk. 1", "20", 0⟩, ⟨"§ 45, stk. 1", "24", 0⟩, ⟨"§ 45, stk. 1", "25", 0⟩, ⟨"§ 45, stk. 1", "26", 0⟩, ⟨"§ 45, stk. 1", "27", 0⟩, ⟨"§ 45, stk. 1", "30", 0⟩, ⟨"§ 45, stk. 1", "31", 0⟩, ⟨"§ 45, stk. 1", "32", 0⟩, ⟨"§ 45, stk. 1", "43", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250160805
