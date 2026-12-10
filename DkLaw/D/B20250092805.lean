import DkLaw.Basic

namespace DkLaw.D.B20250092805
open DkLaw

def law : Law :=
  ⟨"B20250092805", "/eli/lta/2025/928", "BEKH",
   "Bekendtgørelse om gebyrer ved godkendte private klage- eller ankenævn", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "25", 0⟩, ⟨"§ 1", "1", 3⟩, ⟨"§ 2", "27", 0⟩, ⟨"§ 2", "2", 1⟩, ⟨"§ 3", "27", 0⟩, ⟨"§ 3", "3", 1⟩, ⟨"§ 4", "27", 0⟩, ⟨"§ 4", "4", 1⟩, ⟨"§ 5", "28", 0⟩, ⟨"§ 6, stk. 1", "24", 0⟩, ⟨"§ 6, stk. 1", "6", 1⟩, ⟨"§ 6, stk. 2", "2", 2⟩, ⟨"§ 6, stk. 2", "25", 1⟩, ⟨"§ 6, stk. 2", "24", 1⟩, ⟨"§ 7", "25", 0⟩, ⟨"§ 8", "31", 0⟩, ⟨"§ 8", "8", 1⟩, ⟨"§ 9", "26", 0⟩, ⟨"§ 10", "25", 0⟩, ⟨"§ 10", "10", 1⟩, ⟨"§ 11", "25", 0⟩, ⟨"§ 12", "26", 0⟩, ⟨"§ 12", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 25", "missing_para"⟩, ⟨"§ 1", "§ 1, stk. 3", "stk_out_of_range"⟩, ⟨"§ 2", "§ 27", "missing_para"⟩, ⟨"§ 3", "§ 27", "missing_para"⟩, ⟨"§ 4", "§ 27", "missing_para"⟩, ⟨"§ 5", "§ 28", "missing_para"⟩, ⟨"§ 6, stk. 1", "§ 24", "missing_para"⟩, ⟨"§ 6, stk. 2", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 6, stk. 2", "§ 25", "missing_para"⟩, ⟨"§ 6, stk. 2", "§ 24", "missing_para"⟩, ⟨"§ 7", "§ 25", "missing_para"⟩, ⟨"§ 8", "§ 31", "missing_para"⟩, ⟨"§ 9", "§ 26", "missing_para"⟩, ⟨"§ 10", "§ 25", "missing_para"⟩, ⟨"§ 11", "§ 25", "missing_para"⟩, ⟨"§ 12", "§ 26", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250092805
