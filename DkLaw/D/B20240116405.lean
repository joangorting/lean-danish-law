import DkLaw.Basic

namespace DkLaw.D.B20240116405
open DkLaw

def law : Law :=
  ⟨"B20240116405", "/eli/lta/2024/1164", "BEKH",
   "Bekendtgørelse om e-handel i offentlige indkøb", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 8, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "60", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 3", "§ 60", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240116405
