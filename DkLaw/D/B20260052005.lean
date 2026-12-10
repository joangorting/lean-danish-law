import DkLaw.Basic

namespace DkLaw.D.B20260052005
open DkLaw

def law : Law :=
  ⟨"B20260052005", "/eli/lta/2026/520", "BEKH",
   "Bekendtgørelse om delegation af socialministerens forpligtelser og beføjelser vedrørende Tilbudsportalen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "14", 1⟩, ⟨"§ 1", "14", 8⟩, ⟨"§ 1", "14", 5⟩, ⟨"§ 1", "14", 6⟩, ⟨"§ 2, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 14", "missing_para"⟩, ⟨"§ 1", "§ 14", "missing_para"⟩, ⟨"§ 1", "§ 14", "missing_para"⟩, ⟨"§ 1", "§ 14", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260052005
