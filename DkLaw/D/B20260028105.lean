import DkLaw.Basic

namespace DkLaw.D.B20260028105
open DkLaw

def law : Law :=
  ⟨"B20260028105", "/eli/lta/2026/281", "BEKH",
   "Bekendtgørelse om udpegning af central myndighed i henhold til lov om udpegning af retlige repræsentanter for visse tjenesteudbydere til indsamling af elektronisk bevismateriale i straffesager", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260028105
