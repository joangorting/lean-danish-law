import DkLaw.Basic

namespace DkLaw.D.B20240158905
open DkLaw

def law : Law :=
  ⟨"B20240158905", "/eli/lta/2024/1589", "BEKH",
   "Bekendtgørelse om kortlægning af adgang til drikkevand for sårbare grupper m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "4", 1⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240158905
