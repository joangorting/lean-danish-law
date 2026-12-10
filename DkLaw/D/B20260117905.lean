import DkLaw.Basic

namespace DkLaw.D.B20260117905
open DkLaw

def law : Law :=
  ⟨"B20260117905", "/eli/lta/2026/1179", "BEKH",
   "Bekendtgørelse for Grønland om delegation af socialministerens beføjelser i sager om børnebortførelse m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "18 a", 0⟩, ⟨"§ 1", "20 d", 0⟩, ⟨"§ 1", "20", 1⟩, ⟨"§ 1", "20 a", 0⟩, ⟨"§ 1", "20 c", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 18 a", "missing_para"⟩, ⟨"§ 1", "§ 20 d", "missing_para"⟩, ⟨"§ 1", "§ 20", "missing_para"⟩, ⟨"§ 1", "§ 20 a", "missing_para"⟩, ⟨"§ 1", "§ 20 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260117905
