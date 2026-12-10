import DkLaw.Basic

namespace DkLaw.D.B20260020205
open DkLaw

def law : Law :=
  ⟨"B20260020205", "/eli/lta/2026/202", "BEKH",
   "Bekendtgørelse om anbringelse og overførsel af personer, som skal udstå fængselsstraf eller forvaring (anbringelses- og overførselsbekendtgørelsen)", "Anbringelses- og overførselsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 4, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 1", "24", 1⟩, ⟨"§ 6, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "24", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "6", 2⟩, ⟨"§ 9, stk. 1", "28", 1⟩, ⟨"§ 9, stk. 1", "28", 3⟩, ⟨"§ 9, stk. 2", "6", 1⟩, ⟨"§ 9, stk. 2", "6", 3⟩, ⟨"§ 9, stk. 3", "6", 1⟩, ⟨"§ 9, stk. 3", "8", 0⟩, ⟨"§ 10, stk. 2", "5", 0⟩, ⟨"§ 10, stk. 2", "6", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 2", "6", 1⟩, ⟨"§ 13, stk. 4", "28", 1⟩, ⟨"§ 13, stk. 4", "28", 3⟩, ⟨"§ 14, stk. 2", "11", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16", "13", 1⟩, ⟨"§ 16", "13", 2⟩, ⟨"§ 16", "13", 3⟩, ⟨"§ 17", "18", 3⟩, ⟨"§ 18, stk. 2", "19", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 21, stk. 1", "17", 0⟩, ⟨"§ 21, stk. 1", "18", 2⟩, ⟨"§ 21, stk. 1", "28", 1⟩, ⟨"§ 21, stk. 1", "28", 3⟩, ⟨"§ 21, stk. 2", "18", 1⟩, ⟨"§ 21, stk. 2", "18", 3⟩, ⟨"§ 21, stk. 3", "18", 1⟩, ⟨"§ 21, stk. 3", "20", 0⟩, ⟨"§ 23, stk. 2", "17", 0⟩, ⟨"§ 23, stk. 2", "18", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 24, stk. 1", "25", 2⟩, ⟨"§ 26", "13", 4⟩, ⟨"§ 26", "28", 1⟩, ⟨"§ 26", "28", 3⟩, ⟨"§ 28, stk. 1", "25", 1⟩, ⟨"§ 28, stk. 1", "25", 2⟩, ⟨"§ 28, stk. 1", "25", 3⟩, ⟨"§ 28, stk. 1", "25", 4⟩, ⟨"§ 28, stk. 1", "21", 3⟩, ⟨"§ 28, stk. 1", "28", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 28, stk. 1", "§ 25, stk. 3", "stk_out_of_range"⟩, ⟨"§ 28, stk. 1", "§ 25, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260020205
