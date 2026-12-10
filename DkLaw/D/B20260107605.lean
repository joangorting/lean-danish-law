import DkLaw.Basic

namespace DkLaw.D.B20260107605
open DkLaw

def law : Law :=
  ⟨"B20260107605", "/eli/lta/2026/1076", "BEKH",
   "Bekendtgørelse om kommunernes låntagning og meddelelse af garantier m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 4, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "15", 0⟩, ⟨"§ 1", "16", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "10", 1⟩, ⟨"§ 2, stk. 1", "3", 1⟩, ⟨"§ 2, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 2", "3", 1⟩, ⟨"§ 2, stk. 2", "10", 1⟩, ⟨"§ 2, stk. 2", "10", 2⟩, ⟨"§ 2, stk. 2", "6", 0⟩, ⟨"§ 2, stk. 4", "11", 0⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 4, stk. 3", "9", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 6", "3", 1⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "8", 0⟩, ⟨"§ 8, stk. 2", "6", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 3", "2", 1⟩, ⟨"§ 10, stk. 7", "9", 0⟩, ⟨"§ 12, stk. 1", "10", 1⟩, ⟨"§ 12, stk. 1", "10", 2⟩, ⟨"§ 12, stk. 1", "10", 3⟩, ⟨"§ 12, stk. 1", "10", 4⟩, ⟨"§ 12, stk. 1", "2", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 3", "2", 3⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 16", "2", 3⟩, ⟨"§ 16", "2", 4⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 16", "9", 0⟩, ⟨"§ 16", "10", 0⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 17, stk. 3", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260107605
