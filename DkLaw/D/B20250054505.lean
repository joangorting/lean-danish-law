import DkLaw.Basic

namespace DkLaw.D.B20250054505
open DkLaw

def law : Law :=
  ⟨"B20250054505", "/eli/lta/2025/545", "BEKH",
   "Bekendtgørelse om dyresundhedsmæssige krav ved indførsel fra tredjelande af bestemte arter af dyr samt avlsmateriale heraf", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250054505
