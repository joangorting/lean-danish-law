import DkLaw.Basic

namespace DkLaw.D.B20260062005
open DkLaw

def law : Law :=
  ⟨"B20260062005", "/eli/lta/2026/620", "BEKH",
   "Bekendtgørelse om opgørelse af den kommunale budgetgaranti", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "14", 2⟩, ⟨"§ 3, stk. 3", "5", 0⟩, ⟨"§ 3, stk. 3", "17", 0⟩, ⟨"§ 3, stk. 3", "18", 0⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 3", "203 a", 2⟩, ⟨"§ 5, stk. 1", "23", 0⟩, ⟨"§ 5, stk. 1", "27 b", 0⟩, ⟨"§ 5, stk. 1", "29", 0⟩, ⟨"§ 5, stk. 1", "34", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "18", 0⟩, ⟨"§ 6, stk. 2", "18", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 2", "18", 0⟩, ⟨"§ 7, stk. 2", "15 d", 0⟩, ⟨"§ 7, stk. 2", "15 f", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "18", 0⟩, ⟨"§ 8, stk. 1", "15 f", 0⟩, ⟨"§ 8, stk. 2", "18", 0⟩, ⟨"§ 8, stk. 2", "15 f", 0⟩, ⟨"§ 9", "15", 0⟩, ⟨"§ 9", "90", 0⟩, ⟨"§ 9", "91", 0⟩, ⟨"§ 9", "18", 0⟩, ⟨"§ 9", "15 f", 0⟩, ⟨"§ 14, stk. 1", "18", 0⟩, ⟨"§ 18, stk. 1", "18", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 3", "§ 203 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 23", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 27 b", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 29", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 34", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 15 d", "missing_para"⟩, ⟨"§ 7, stk. 2", "§ 15 f", "missing_para"⟩, ⟨"§ 8, stk. 1", "§ 15 f", "missing_para"⟩, ⟨"§ 8, stk. 2", "§ 15 f", "missing_para"⟩, ⟨"§ 9", "§ 90", "missing_para"⟩, ⟨"§ 9", "§ 91", "missing_para"⟩, ⟨"§ 9", "§ 15 f", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260062005
