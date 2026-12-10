import DkLaw.Basic
import DkLaw.D.A20250113529
import DkLaw.D.A20260001329
import DkLaw.D.A20260080529

namespace DkLaw.C.B20240003605
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20250113529", "67", 4⟩, ⟨"Indledning (hjemmel)", "A20250113529", "69", 0⟩, ⟨"Indledning (hjemmel)", "A20250113529", "105 h", 12⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20260001329", "9 b", 3⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260080529", "62", 1⟩, ⟨"§ 3, stk. 2", "A20260080529", "100", 6⟩, ⟨"§ 14, stk. 3", "A20260080529", "61", 4⟩, ⟨"§ 14, stk. 3", "A20260080529", "100", 1⟩, ⟨"Indledning (hjemmel)", "A20260080529", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20260080529", "100", 7⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20240003605
