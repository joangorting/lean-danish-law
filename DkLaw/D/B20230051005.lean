import DkLaw.Basic

namespace DkLaw.D.B20230051005
open DkLaw

def law : Law :=
  ⟨"B20230051005", "/eli/lta/2023/510", "BEKH",
   "Bekendtgørelse om delegation af ældreministerens beføjelser i lov om udlodning af overskud fra lotteri og visse beføjelser i finansloven", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 0⟩, ⟨"§ 2", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 7", "missing_para"⟩, ⟨"§ 2", "§ 15", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230051005
