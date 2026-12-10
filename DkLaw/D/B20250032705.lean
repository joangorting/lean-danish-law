import DkLaw.Basic

namespace DkLaw.D.B20250032705
open DkLaw

def law : Law :=
  ⟨"B20250032705", "/eli/lta/2025/327", "BEKH",
   "Bekendtgørelse om tilskud til branchesamarbejder om cybersikkerhed", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 9, stk. 1", "12", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11", "3", 4⟩, ⟨"§ 11", "4", 2⟩, ⟨"§ 13, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250032705
