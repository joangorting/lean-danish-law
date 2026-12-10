import DkLaw.Basic

namespace DkLaw.D.B20250181505
open DkLaw

def law : Law :=
  ⟨"B20250181505", "/eli/lta/2025/1815", "BEKH",
   "Bekendtgørelse om menighedsråds medvirken ved ansættelse i præste- og provstestillinger m.m.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 8, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 2", "10", 0⟩, ⟨"§ 1, stk. 2", "11", 0⟩, ⟨"§ 1, stk. 2", "19", 0⟩, ⟨"§ 1, stk. 2", "22", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "10", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 4", "10", 7⟩, ⟨"§ 5, stk. 4", "11", 3⟩, ⟨"§ 10, stk. 6", "10", 3⟩, ⟨"§ 10, stk. 6", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 10, stk. 7", "11", 3⟩, ⟨"§ 10, stk. 8", "8", 2⟩, ⟨"§ 10, stk. 8", "10", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 16, stk. 5", "16", 3⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 18", "16", 2⟩, ⟨"§ 18", "16", 3⟩, ⟨"§ 18", "16", 4⟩, ⟨"§ 18", "16", 5⟩, ⟨"§ 19", "6", 4⟩, ⟨"§ 19", "7", 0⟩, ⟨"§ 19", "8", 2⟩, ⟨"§ 19", "12", 4⟩, ⟨"§ 19", "13", 0⟩, ⟨"§ 19", "14", 2⟩, ⟨"§ 20, stk. 1", "5", 0⟩, ⟨"§ 20, stk. 2", "6", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250181505
