import DkLaw.Basic

namespace DkLaw.D.B20260032905
open DkLaw

def law : Law :=
  ⟨"B20260032905", "/eli/lta/2026/329", "BEKH",
   "Bekendtgørelse om udlejning af motorkøretøjer uden fører", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "9", 0⟩, ⟨"§ 1, stk. 4", "4", 2⟩, ⟨"§ 1, stk. 4", "5", 0⟩, ⟨"§ 1, stk. 4", "6", 0⟩, ⟨"§ 1, stk. 4", "10", 0⟩, ⟨"§ 4, stk. 1", "5", 3⟩, ⟨"§ 5, stk. 2", "10", 0⟩, ⟨"§ 5, stk. 2", "13", 2⟩, ⟨"§ 5, stk. 2", "14", 0⟩, ⟨"§ 5, stk. 3", "4", 2⟩, ⟨"§ 7, stk. 1", "4", 3⟩, ⟨"§ 7, stk. 1", "4", 4⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 10, stk. 1", "5", 3⟩, ⟨"§ 15", "10", 1⟩, ⟨"§ 16", "14", 0⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 1", "5", 0⟩, ⟨"§ 17, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18", "5", 1⟩, ⟨"§ 18", "7", 1⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "5", 3⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "7", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 1", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 1", "§ 4, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260032905
