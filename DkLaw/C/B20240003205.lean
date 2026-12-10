import DkLaw.Basic
import DkLaw.D.A20250113529
import DkLaw.D.A20260001329

namespace DkLaw.C.B20240003205
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 4", "A20250113529", "105 i", 2⟩, ⟨"§ 17", "A20250113529", "105 i", 2⟩, ⟨"§ 19", "A20250113529", "105 i", 2⟩, ⟨"§ 20", "A20250113529", "105 i", 2⟩, ⟨"Indledning (hjemmel)", "A20250113529", "105 i", 6⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1", "A20260001329", "9 b", 0⟩, ⟨"§ 1", "A20260001329", "9 c", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20240003205
