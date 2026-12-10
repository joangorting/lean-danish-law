import DkLaw.Basic

namespace DkLaw.D.B20250003905
open DkLaw

def law : Law :=
  ⟨"B20250003905", "/eli/lta/2025/39", "BEKH",
   "Bekendtgørelse om delegation af justitsministerens beføjelser til at træffe afgørelse om overførsel af foranstaltninger m.v. efter kriminallov for Grønland til Direktoratet for Kriminalforsorgen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "255", 1⟩, ⟨"§ 1", "257", 0⟩, ⟨"§ 1", "259", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 255", "missing_para"⟩, ⟨"§ 1", "§ 257", "missing_para"⟩, ⟨"§ 1", "§ 259", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250003905
