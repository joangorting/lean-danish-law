import DkLaw.Basic

namespace DkLaw.D.B20260000405
open DkLaw

def law : Law :=
  ⟨"B20260000405", "/eli/lta/2026/4", "BEKH",
   "Bekendtgørelse om beregning af og fradrag i ledighedsydelsen samt afholdelse af og varsling af ferie med ledighedsydelse", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 8, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "17", 0⟩, ⟨"§ 2", "14", 0⟩, ⟨"§ 2", "16", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 2", "5", 3⟩, ⟨"§ 5, stk. 2", "5", 4⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "1", 0⟩, ⟨"§ 9, stk. 7", "10", 3⟩, ⟨"§ 9, stk. 8", "9", 2⟩, ⟨"§ 9, stk. 8", "9", 5⟩, ⟨"§ 9, stk. 8", "9", 6⟩, ⟨"§ 9, stk. 8", "9", 7⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 13", "16", 0⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 14", "5", 0⟩, ⟨"§ 14", "6", 1⟩, ⟨"§ 14", "6", 2⟩, ⟨"§ 14", "7", 0⟩, ⟨"§ 14", "8", 0⟩, ⟨"§ 14", "11", 0⟩, ⟨"§ 15", "4", 0⟩, ⟨"§ 15", "9", 5⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16", "14", 0⟩, ⟨"§ 17", "16", 2⟩, ⟨"§ 19, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 17", "§ 16, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260000405
