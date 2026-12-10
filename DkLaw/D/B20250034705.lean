import DkLaw.Basic

namespace DkLaw.D.B20250034705
open DkLaw

def law : Law :=
  ⟨"B20250034705", "/eli/lta/2025/347", "BEKH",
   "Bekendtgørelse om tilslutning af producenter af vedvarende gas eller kulstoffattig gas til det metanbaserede gassystem", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 3", "7", 2⟩, ⟨"§ 6, stk. 3", "7", 0⟩, ⟨"§ 6, stk. 6", "6", 1⟩, ⟨"§ 6, stk. 7", "6", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250034705
