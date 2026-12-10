import DkLaw.Basic

namespace DkLaw.D.B20260094805
open DkLaw

def law : Law :=
  ⟨"B20260094805", "/eli/lta/2026/948", "BEKH",
   "Bekendtgørelse om momsrefusionsordning for kommuner og regioner", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 7, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 2⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 5", "9", 1⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 12", "1", 0⟩, ⟨"§ 12", "5", 0⟩, ⟨"§ 12", "6", 0⟩, ⟨"§ 13, stk. 3", "6", 1⟩, ⟨"§ 13, stk. 3", "6", 2⟩, ⟨"§ 13, stk. 3", "6", 3⟩, ⟨"§ 13, stk. 3", "6", 4⟩, ⟨"§ 13, stk. 4", "8", 1⟩, ⟨"§ 13, stk. 4", "8", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260094805
