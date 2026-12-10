import DkLaw.Basic

namespace DkLaw.D.B20260006705
open DkLaw

def law : Law :=
  ⟨"B20260006705", "/eli/lta/2026/67", "BEKH",
   "Bekendtgørelse om erhvervsuddannelsen til bager og konditor", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 3⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 7, stk. 2", "7", 4⟩, ⟨"§ 7, stk. 4", "5", 1⟩, ⟨"§ 7, stk. 4", "6", 1⟩, ⟨"§ 9, stk. 4", "9", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260006705
