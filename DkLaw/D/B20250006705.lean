import DkLaw.Basic

namespace DkLaw.D.B20250006705
open DkLaw

def law : Law :=
  ⟨"B20250006705", "/eli/lta/2025/67", "BEKH",
   "Bekendtgørelse om initiativer til fremme af ligestilling af kvinder og mænd", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 3", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250006705
