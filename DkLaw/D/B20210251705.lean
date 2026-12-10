import DkLaw.Basic

namespace DkLaw.D.B20210251705
open DkLaw

def law : Law :=
  ⟨"B20210251705", "/eli/lta/2021/2517", "BEKH",
   "Bekendtgørelse om tovbaneanlæg", "Tovbanebekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210251705
