import DkLaw.Basic

namespace DkLaw.D.B20250180805
open DkLaw

def law : Law :=
  ⟨"B20250180805", "/eli/lta/2025/1808", "BEKH",
   "Bekendtgørelse om administration af internationale naturbeskyttelsesområder og beskyttelse af visse arter ved søopmåling", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 5, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 5", "6", 0⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 6", "3", 3⟩, ⟨"§ 3, stk. 6", "3", 4⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 5", "6", 0⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 3⟩, ⟨"§ 6, stk. 1", "3", 5⟩, ⟨"§ 6, stk. 2", "5", 5⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250180805
