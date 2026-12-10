import DkLaw.Basic

namespace DkLaw.D.B20230050905
open DkLaw

def law : Law :=
  ⟨"B20230050905", "/eli/lta/2023/509", "BEKH",
   "Bekendtgørelse om delegation af social- og boligministerens beføjelser i lov om udlodning af overskud fra lotteri og visse beføjelser i finansloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 15", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230050905
