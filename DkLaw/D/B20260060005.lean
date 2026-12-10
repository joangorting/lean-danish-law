import DkLaw.Basic

namespace DkLaw.D.B20260060005
open DkLaw

def law : Law :=
  ⟨"B20260060005", "/eli/lta/2026/600", "BEKH",
   "Bekendtgørelse om kontrol med arbejdsmiljøet ved risiko for større uheld med farlige stoffer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "4", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 9, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 3", "8", 3⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 11", "12", 3⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "9", 1⟩, ⟨"§ 13, stk. 1", "9", 2⟩, ⟨"§ 13, stk. 1", "9", 3⟩, ⟨"§ 13, stk. 1", "9", 4⟩, ⟨"§ 13, stk. 1", "9", 5⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 3", "§ 8, stk. 2", "stk_out_of_range"⟩, ⟨"§ 9, stk. 3", "§ 8, stk. 3", "stk_out_of_range"⟩, ⟨"§ 11", "§ 12, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260060005
