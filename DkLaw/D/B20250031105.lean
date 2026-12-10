import DkLaw.Basic

namespace DkLaw.D.B20250031105
open DkLaw

def law : Law :=
  ⟨"B20250031105", "/eli/lta/2025/311", "BEKH",
   "Bekendtgørelse om etablering af en IP fast track-ordning til design og varemærke (IP fast track-ordning)", "IP fast track-ordning",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 5", "12", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250031105
