import DkLaw.Basic

namespace DkLaw.D.B20220129205
open DkLaw

def law : Law :=
  ⟨"B20220129205", "/eli/lta/2022/1292", "BEKH",
   "Bekendtgørelse om udmåling af tilskud til ansættelse af hjælpere og borgerstyret personlig assistance efter lov om social service", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "5", 1⟩, ⟨"§ 3, stk. 1", "5", 2⟩, ⟨"§ 3, stk. 1", "5", 3⟩, ⟨"§ 3, stk. 1", "5", 5⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 1", "10", 0⟩, ⟨"§ 3, stk. 2", "10", 0⟩, ⟨"§ 4, stk. 1", "5", 1⟩, ⟨"§ 4, stk. 1", "5", 2⟩, ⟨"§ 4, stk. 1", "5", 3⟩, ⟨"§ 4, stk. 1", "5", 5⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 2", "5", 4⟩, ⟨"§ 4, stk. 2", "6", 0⟩, ⟨"§ 4, stk. 2", "7", 0⟩, ⟨"§ 4, stk. 2", "9", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 11, stk. 2", "5", 4⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 2", "9", 0⟩, ⟨"§ 12, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 3", "10", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 1", "5", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220129205
