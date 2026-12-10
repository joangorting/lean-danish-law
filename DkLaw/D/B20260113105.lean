import DkLaw.Basic

namespace DkLaw.D.B20260113105
open DkLaw

def law : Law :=
  ⟨"B20260113105", "/eli/lta/2026/1131", "BEKH",
   "Bekendtgørelse om et prisloft og maksimalpris for opvarmet vand eller damp fra affaldsforbrændingsanlæg", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 3", "5", 0⟩, ⟨"§ 3", "7", 0⟩, ⟨"§ 3", "8", 0⟩, ⟨"§ 3", "10", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 3", "11", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "8", 3⟩, ⟨"§ 8, stk. 1", "8", 4⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "9", 0⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 5", "3", 0⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "9", 2⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12", "7", 0⟩, ⟨"§ 13, stk. 3", "7", 0⟩, ⟨"§ 13, stk. 3", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260113105
