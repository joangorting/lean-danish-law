import DkLaw.Basic

namespace DkLaw.D.B20260107505
open DkLaw

def law : Law :=
  ⟨"B20260107505", "/eli/lta/2026/1075", "BEKH",
   "Bekendtgørelse om regionernes låntagning og meddelelse af garantier m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "9", 1⟩, ⟨"§ 1, stk. 2", "2", 1⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 3", "8", 0⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 6", "2", 1⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 10, stk. 3", "8", 0⟩, ⟨"§ 12, stk. 1", "9", 1⟩, ⟨"§ 12, stk. 1", "9", 2⟩, ⟨"§ 12, stk. 1", "9", 3⟩, ⟨"§ 12, stk. 1", "10", 1⟩, ⟨"§ 12, stk. 1", "10", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "2", 2⟩, ⟨"§ 15, stk. 3", "2", 3⟩, ⟨"§ 16, stk. 3", "1", 3⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260107505
