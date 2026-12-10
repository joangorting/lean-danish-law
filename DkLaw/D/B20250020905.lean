import DkLaw.Basic

namespace DkLaw.D.B20250020905
open DkLaw

def law : Law :=
  ⟨"B20250020905", "/eli/lta/2025/209", "BEKH",
   "Bekendtgørelse om branchefællesskaber for arbejdsmiljø", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 4, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)))) "28" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 8, []⟩ .leaf)) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 4, []⟩ .leaf) "34" ⟨"active", 6, []⟩ .leaf) "35" ⟨"active", 3, []⟩ (.node .leaf "36" ⟨"active", 1, []⟩ .leaf))) "37" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "40" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 17, stk. 1", "17", 2⟩, ⟨"§ 17, stk. 1", "17", 3⟩, ⟨"§ 17, stk. 1", "17", 4⟩, ⟨"§ 17, stk. 1", "17", 5⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 17, stk. 5", "17", 0⟩, ⟨"§ 17, stk. 5", "17", 1⟩, ⟨"§ 20, stk. 2", "29", 1⟩, ⟨"§ 22, stk. 1", "29", 0⟩, ⟨"§ 22, stk. 3", "29", 3⟩, ⟨"§ 23, stk. 1", "34", 0⟩, ⟨"§ 26", "15", 0⟩, ⟨"§ 28, stk. 1", "20", 2⟩, ⟨"§ 28, stk. 2", "11", 2⟩, ⟨"§ 31, stk. 6", "11", 2⟩, ⟨"§ 31, stk. 7", "38", 6⟩, ⟨"§ 33, stk. 4", "11", 2⟩, ⟨"§ 34, stk. 1", "23", 0⟩, ⟨"§ 34, stk. 1", "25", 0⟩, ⟨"§ 34, stk. 5", "31", 7⟩, ⟨"§ 34, stk. 5", "23", 1⟩, ⟨"§ 35, stk. 3", "17", 5⟩, ⟨"§ 36", "13", 0⟩, ⟨"§ 36", "17", 0⟩, ⟨"§ 36", "25", 0⟩, ⟨"§ 38", "3", 0⟩, ⟨"§ 38", "6", 0⟩, ⟨"§ 38", "13", 0⟩, ⟨"§ 38", "18", 0⟩, ⟨"§ 38", "21", 0⟩, ⟨"§ 38", "26", 0⟩, ⟨"§ 38", "29", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 31, stk. 7", "§ 38, stk. 6", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250020905
