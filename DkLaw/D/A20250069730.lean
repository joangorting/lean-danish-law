import DkLaw.Basic

namespace DkLaw.D.A20250069730
open DkLaw

def law : Law :=
  ⟨"A20250069730", "/eli/lta/2025/697", "LOVH",
   "Lov om én indgang for produktionsvirksomheder og statslig udpegning af industriparker", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 8, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "8", 0⟩, ⟨"§ 3, stk. 2", "10", 0⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 2", "10", 0⟩, ⟨"§ 7, stk. 3", "8", 0⟩, ⟨"§ 7, stk. 3", "10", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 2", "12", 8⟩, ⟨"§ 12, stk. 3", "20", 1⟩, ⟨"§ 12, stk. 7", "5", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 1⟩, ⟨"§ 16, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 1", "15", 1⟩, ⟨"§ 17, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 3", "15", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250069730
