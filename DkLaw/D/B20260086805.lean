import DkLaw.Basic

namespace DkLaw.D.B20260086805
open DkLaw

def law : Law :=
  ⟨"B20260086805", "/eli/lta/2026/868", "BEKH",
   "Bekendtgørelse for Færøerne om forlængelse af opholdsgrundlag efter lov om midlertidig opholdstilladelse til personer, der er fordrevet fra Ukraine", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260086805
