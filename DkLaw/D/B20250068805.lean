import DkLaw.Basic

namespace DkLaw.D.B20250068805
open DkLaw

def law : Law :=
  ⟨"B20250068805", "/eli/lta/2025/688", "BEKH",
   "Bekendtgørelse om offentliggørelse af oplysninger om virksomheder med et internationalt arbejdsmiljøcertifikat efter ISO 45001", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250068805
