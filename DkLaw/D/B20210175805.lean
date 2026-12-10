import DkLaw.Basic

namespace DkLaw.D.B20210175805
open DkLaw

def law : Law :=
  ⟨"B20210175805", "/eli/lta/2021/1758", "BEKH",
   "Bekendtgørelse om tillæg til refusion til arbejdsgivere efter barselsloven, lov om sygedagpenge og lov om aktiv socialpolitik", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "11", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210175805
