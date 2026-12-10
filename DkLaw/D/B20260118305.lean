import DkLaw.Basic

namespace DkLaw.D.B20260118305
open DkLaw

def law : Law :=
  ⟨"B20260118305", "/eli/lta/2026/1183", "BEKH",
   "Bekendtgørelse om plejeoversigten", "Plejeoverblikket",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "3", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "6", 0⟩, ⟨"§ 4, stk. 2", "8", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 3", "8", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "2", 0⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 2", "10", 0⟩, ⟨"§ 14, stk. 2", "11", 0⟩, ⟨"§ 14, stk. 3", "10", 0⟩, ⟨"§ 14, stk. 3", "11", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 15, stk. 2", "4", 0⟩, ⟨"§ 15, stk. 3", "10", 0⟩, ⟨"§ 15, stk. 3", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260118305
