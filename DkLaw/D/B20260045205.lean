import DkLaw.Basic

namespace DkLaw.D.B20260045205
open DkLaw

def law : Law :=
  ⟨"B20260045205", "/eli/lta/2026/452", "BEKH",
   "Bekendtgørelse om anmeldelse af smitsomme sygdomme", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "13", 2⟩, ⟨"§ 2, stk. 3", "13", 3⟩, ⟨"§ 2, stk. 3", "14", 1⟩, ⟨"§ 2, stk. 3", "14", 3⟩, ⟨"§ 2, stk. 3", "14", 4⟩, ⟨"§ 2, stk. 6", "10", 0⟩, ⟨"§ 2, stk. 6", "12", 0⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 2, stk. 7", "2", 6⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "5", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 2", "2", 6⟩, ⟨"§ 9", "2", 6⟩, ⟨"§ 11", "2", 6⟩, ⟨"§ 12, stk. 1", "2", 6⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 2", "5", 0⟩, ⟨"§ 14, stk. 4", "14", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260045205
